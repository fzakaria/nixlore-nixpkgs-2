From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: add patch for exiv2 0.28
Date: Sun, 01 Oct 2023 19:25:37 +0000
Message-ID: <258115.rc1342177918@nixpkgs.nixlore.dev>
In-Reply-To: <258115.rc1342176897@nixpkgs.nixlore.dev>
References: <258115@nixpkgs.nixlore.dev> <258115.rc1342176897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258115#discussion_r1342177918
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -141,6 +142,11 @@ in mkDerivation rec {
>        pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
>        qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
>      })
> +    (fetchpatch {

Done.
