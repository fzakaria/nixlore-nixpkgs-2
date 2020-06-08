From: "fanquake" <fanquake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.19.1 -> 0.20.0
Date: Mon, 08 Jun 2020 13:26:20 +0000
Message-ID: <89415.rc436699199@nixpkgs.nixlore.dev>
In-Reply-To: <89415.patch.66fd218bac88@nixpkgs.nixlore.dev>
References: <89415@nixpkgs.nixlore.dev> <89415.patch.66fd218bac88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89415#discussion_r436699199
X-GitHub-Login: fanquake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -1,57 +1,73 @@
> [...]
> +{ stdenv
> +, fetchurl
> +, pkgconfig
> +, autoreconfHook
> +, db48
> +, boost
> +, zeromq
> +, rapidcheck

We have removed our [rapidcheck integration and tests](https://github.com/bitcoin/bitcoin/pull/18514), so you should be able to drop this dependency.
