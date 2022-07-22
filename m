From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.0.0 -> 5.1.0
Date: Fri, 22 Jul 2022 18:06:02 +0000
Message-ID: <182392.rc927884693@nixpkgs.nixlore.dev>
In-Reply-To: <182392.patch.5f564536bb64@nixpkgs.nixlore.dev>
References: <182392@nixpkgs.nixlore.dev> <182392.patch.5f564536bb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182392#discussion_r927884693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -1,19 +1,18 @@
> [...]
> -, makeWrapper, cargo, pkg-config, curl, coreutils, boost179, db62, hexdump
> -, libsodium, libevent, testers, utf8cpp, util-linux, withDaemon ? true
> -, withMining ? true, withUtils ? true, withWallet ? true, withZmq ? true, zcash
> -, zeromq
> +{ autoreconfHook, boost179, cargo, coreutils, curl, cxx-rs, db62, fetchFromGitHub
> +, hexdump, lib, libevent, libsodium, makeWrapper, rust, rustPlatform, pkg-config
> +, stdenv, testers, utf8cpp, util-linux, withDaemon ? true, withMining ? true
> +, withUtils ? true, withWallet ? true, withZmq ? true, zcash, zeromq

Do we really need all of these options? They are not really tested and likely don't fully work out of the box.
