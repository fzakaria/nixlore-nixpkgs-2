From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: octave_kernel at 0.32.0, metakernel at 0.27.5
Date: Sat, 22 May 2021 06:01:06 +0000
Message-ID: <123948.rc637360384@nixpkgs.nixlore.dev>
In-Reply-To: <123948.rc637338637@nixpkgs.nixlore.dev>
References: <123948@nixpkgs.nixlore.dev> <123948.rc637338637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123948#discussion_r637360384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, pythonPackages }:

in this case, it's not such much pinning as the ability to override packages. When using a package set, people would need to override the entire package set, then pass that to the package to then change it.

Either way, the desired outcome is to have individual packages passed
