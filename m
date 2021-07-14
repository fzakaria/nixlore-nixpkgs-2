From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Wed, 14 Jul 2021 14:29:02 +0000
Message-ID: <128145.rc669668889@nixpkgs.nixlore.dev>
In-Reply-To: <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r669668889
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -1,13 +1,20 @@
>  { stdenv, fetchurl, python3Packages, makeWrapper
> -, enablePlayer ? true, libvlc, qt5, lib }:
> +, libtorrent-rasterbar-1_2_x
> +, enablePlayer ? true, qt5, lib }:

I think this `enablePlayer` option should also be removed.
