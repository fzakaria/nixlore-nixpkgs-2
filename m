From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfstudio2023: init at 2023.0.3, pdfstudio2022: 2022.2.4 -> 2022.2.5, pdfstudio2021: 2021.2.1 -> 2022.2.2, pdfstudioviewer: 2022.2.4->2023.0
Date: Wed, 11 Oct 2023 22:18:31 +0000
Message-ID: <260355.rc1355838143@nixpkgs.nixlore.dev>
In-Reply-To: <260355.rc1354338254@nixpkgs.nixlore.dev>
References: <260355@nixpkgs.nixlore.dev> <260355.rc1354338254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260355#discussion_r1355838143
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -31,27 +31,23 @@ in
> [...]
>      inherit desktopName pname program year;
> -    version = "${year}.2.4";
> +    version = "${year}.0.3";
>      longDescription = ''
>        PDF Studio Viewer is an easy to use, full-featured PDF editing software. This is the free edition. For the standard/pro edition, see the package pdfstudio.
>      '';
>      src = fetchurl {
>        url = "https://download.qoppa.com/pdfstudioviewer/PDFStudioViewer_linux64.deb";

The link you gave is the one for the full version, packaged as `pdfstudio2023`, which needs payment and activation. The package `pdfstudioviewer` is intended for the free version. I don't know of any link for the pdfstudioviewer deb file that matches the URL schema of the full versions.
