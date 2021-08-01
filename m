From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.13.0 -> 2021-07-09
Date: Sun, 01 Aug 2021 08:13:17 +0000
Message-ID: <132197.rc680472145@nixpkgs.nixlore.dev>
In-Reply-To: <132197.rc680469643@nixpkgs.nixlore.dev>
References: <132197@nixpkgs.nixlore.dev> <132197.rc680469643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132197#discussion_r680472145
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
> @@ -1,18 +1,20 @@
> -{ fetchurl, lib, nettools, pythonPackages, texinfo }:
> +{ fetchurl, lib, nettools, python3Packages, texinfo, fetchFromGitHub }:

Thanks!
