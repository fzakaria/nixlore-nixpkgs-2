From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: fix nixos tests on aarch64
Date: Mon, 02 May 2022 13:32:02 +0000
Message-ID: <170507.rc862848137@nixpkgs.nixlore.dev>
In-Reply-To: <170507.rc859969108@nixpkgs.nixlore.dev>
References: <170507@nixpkgs.nixlore.dev> <170507.rc859969108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170507#discussion_r862848137
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
> @@ -6,16 +6,47 @@ let
> [...]
> +
> +  alpine-rootfs = {
> +    x86_64-linux = pkgs.fetchurl {
> +      url = "https://tarballs.nixos.org/alpine/3.12/rootfs.tar.xz";
> +      hash = "sha256-Tba9sSoaiMtQLY45u7p5DMqXTSDgs/763L/SQp0bkCA=";
> +    };
> +    aarch64-linux = pkgs.fetchurl {
> +      url = "https://dl-cdn.alpinelinux.org/alpine/v3.15/releases/aarch64/alpine-minirootfs-3.15.4-aarch64.tar.gz";

Yeah, sounds good 🙂 (I myself don't have merging rights though, so we have to wait for someone else to review anyway)
