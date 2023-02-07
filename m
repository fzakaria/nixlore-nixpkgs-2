From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-image-viewer: fix build with libraw 0.21.1
Date: Tue, 07 Feb 2023 03:11:39 +0000
Message-ID: <215040.rc1098130404@nixpkgs.nixlore.dev>
In-Reply-To: <215040.patch.8aee03feff83@nixpkgs.nixlore.dev>
References: <215040@nixpkgs.nixlore.dev> <215040.patch.8aee03feff83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215040#discussion_r1098130404
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix b/pkgs/desktops/deepin/apps/deepin-image-viewer/default.nix
> @@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/linuxdeepin/deepin-image-viewer/commit/4a046e6207fea306e592fddc33c1285cf719a63d.patch";
>        sha256 = "sha256-aIgYmq6WDfCE+ZcD0GshxM+QmBWZGjh9MzZcTMrhBJ0=";
>      })
> +    (fetchpatch {
> +      name = "fix build with libraw 0.21";
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/deepin-image-viewer/trunk/libraw-0.21.patch";

This url is not permanent, please point it to a specific commit.
