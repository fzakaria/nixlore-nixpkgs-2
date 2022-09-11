From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdfstudio/pdfstudioviewer: improve package naming schemes and add/uprade to 2022.0.2
Date: Sun, 11 Sep 2022 20:02:19 +0000
Message-ID: <189813.rc967881313@nixpkgs.nixlore.dev>
In-Reply-To: <189813.rc966833653@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev> <189813.rc966833653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813#discussion_r967881313
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26222,14 +26222,19 @@ with pkgs;
> [...]
> +  pdfstudio2021 = import ../applications/misc/pdfstudio {
> +    inherit callPackage fetchurl libgccjit jdk11 jdk17;
> +    year = "2021";
> +  };
> +
> +  pdfstudio2022 = import ../applications/misc/pdfstudio {
> +    inherit callPackage fetchurl libgccjit jdk11 jdk17;
> +    year = "2022";

Thanks for the suggestion. Fixed!
