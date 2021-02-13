From: "Mizux" <Mizux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cbc: 2.10.3 -> 2.10.4
Date: Sat, 13 Feb 2021 20:39:21 +0000
Message-ID: <112951.rc575711175@nixpkgs.nixlore.dev>
In-Reply-To: <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
References: <112951@nixpkgs.nixlore.dev> <112951.patch.aadc742643d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112951#discussion_r575711175
X-GitHub-Login: Mizux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,30 +1,74 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, cmake
> +, abseil-cpp
> +, bzip2
> +, zlib
> +, gflags

can remove gflags and glog
see: https://github.com/google/or-tools/releases/tag/v8.1
