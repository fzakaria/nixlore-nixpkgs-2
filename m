From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Tue, 27 Jul 2021 21:28:00 +0000
Message-ID: <131271.rc677812960@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc677445128@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc677445128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r677812960
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin-classic.nix b/pkgs/applications/blockchains/bitcoin-classic.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, openssl, db48, boost
> -, zlib, miniupnpc, qtbase ? null, qttools ? null, util-linux, protobuf, qrencode, libevent

See the first PR commit which takes care of these issues. Note how none of the bitcoin packages are being rebuilt :)
