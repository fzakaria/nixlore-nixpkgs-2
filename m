From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 16 Mar 2021 11:47:49 +0000
Message-ID: <116501.rc595093966@nixpkgs.nixlore.dev>
In-Reply-To: <116501.patch.8344282cc85a@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev> <116501.patch.8344282cc85a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501#discussion_r595093966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -73,12 +79,9 @@ in stdenv.mkDerivation rec {
>      glib zlib cairo openssl fuse
>      xz inotify-tools libarchive
>      squashfsTools makeWrapper

makeWrapper belongs into nativeBuildInputs.
