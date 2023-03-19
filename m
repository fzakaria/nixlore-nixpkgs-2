From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: add libpng to sagelib, import package update patches
Date: Sun, 19 Mar 2023 16:38:36 +0000
Message-ID: <221718.rc1141407830@nixpkgs.nixlore.dev>
In-Reply-To: <221718.patch.c13d98c7bf50@nixpkgs.nixlore.dev>
References: <221718@nixpkgs.nixlore.dev> <221718.patch.c13d98c7bf50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221718#discussion_r1141407830
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -127,6 +127,23 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://github.com/sagemath/sage/commit/23471e2d242c4de8789d7b1fc8b07a4b1d1e595a.diff";
> +      sha256 = "sha256-wvH4BvDiaBv7jbOP8LvOE5Vs16Kcwz/C9jLpEMohzLQ=";
> +    })
> +
> +    # positively reviewed
> +    (fetchpatch {
> +      name = "matplotlib-3.7.0-upgrade.patch";
> +      url = "https://github.com/sagemath/sage/pull/35177.diff";

Sage development moved to GitHub. I have a commit migrating the existing patches as part of #218014, but I want to wait for a couple of patches to be merged upstream first. The patches here are more urgent.
