From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: add patch for exiv2 0.28
Date: Sun, 01 Oct 2023 19:15:17 +0000
Message-ID: <258115.rc1342176897@nixpkgs.nixlore.dev>
In-Reply-To: <258115.patch.b2ef0ae4cf1e@nixpkgs.nixlore.dev>
References: <258115@nixpkgs.nixlore.dev> <258115.patch.b2ef0ae4cf1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258115#discussion_r1342176897
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -141,6 +142,11 @@ in mkDerivation rec {
>        pyQt5PackageDir = "${py.pkgs.pyqt5}/${py.pkgs.python.sitePackages}";
>        qsciPackageDir = "${py.pkgs.qscintilla-qt5}/${py.pkgs.python.sitePackages}";
>      })
> +    (fetchpatch {

If possible, I would try to use upstream [patch](https://github.com/qgis/QGIS/commit/32f5418fc4f7bb2ee986dee1824ff2989c113a94) for exiv 0.28.
