From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QGIS 3.28 -> QGIS 3.32.2
Date: Tue, 22 Aug 2023 09:07:31 +0000
Message-ID: <250571.rc1301308289@nixpkgs.nixlore.dev>
In-Reply-To: <250571.patch.c474ee706b1d@nixpkgs.nixlore.dev>
References: <250571@nixpkgs.nixlore.dev> <250571.patch.c474ee706b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250571#discussion_r1301308289
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -38,7 +38,7 @@
>  , pdal
>  , zstd
>  , makeWrapper
> -, wrapGAppsHook

Did you test that `wrapGAppsHook` is really not needed on non-NixOS platforms ?
