From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdfstudio/pdfstudioviewer: improve package naming schemes and add/uprade to 2022.0.2
Date: Fri, 09 Sep 2022 09:31:52 +0000
Message-ID: <189813.rc966836274@nixpkgs.nixlore.dev>
In-Reply-To: <189813@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813#discussion_r966836274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,42 +1,68 @@
> [...]
> -    desktopName = "PDF Studio Viewer";
> -    longDescription = ''
> -      PDF Studio Viewer is an easy to use, full-featured PDF editing software. This is the free edition. For the standard/pro edition, see the package pdfstudio.
> -    '';
>      src = fetchurl {
> -      url = makeurl { inherit pname year version; };
> -      sha256 = "sha256-RjVfl3wRK4bqNwSZr2R0CNx4urHTL0QLmKdogEnySWU=";
> +      url = "https://download.qoppa.com/pdfstudio/v2021/PDFStudio_v2021_2_0_linux64.deb";

Please substitute the version number.
