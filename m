From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdfstudio/pdfstudioviewer: improve package naming schemes and add/uprade to 2022.0.2
Date: Sun, 11 Sep 2022 20:02:54 +0000
Message-ID: <189813.rc967881362@nixpkgs.nixlore.dev>
In-Reply-To: <189813.rc966836359@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev> <189813.rc966836359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813#discussion_r967881362
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,42 +1,68 @@
> [...]
> +    jdk = jdk11;
> +  };
> +
> +  pdfstudio2022 = callPackage ./common.nix rec {
> +    inherit desktopName longDescription pname program year;
> +    version = "${year}.0.2";
> +    src = fetchurl {
> +      url = "https://download.qoppa.com/pdfstudio/v2022/PDFStudio_v2022_0_2_linux64_adoptium17.deb";

I assume you meant in the URL? Done!
