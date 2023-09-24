From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Sun, 24 Sep 2023 07:53:09 +0000
Message-ID: <250792.rc1335140421@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.2295751a5ad9@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.2295751a5ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1335140421
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rkvm/default.nix b/pkgs/tools/misc/rkvm/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +, pkg-config
> +, libevdev
> +, clang
> +, fetchpatch

These are not used.
```suggestion
```
