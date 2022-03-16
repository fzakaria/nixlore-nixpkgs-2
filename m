From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netproc: init at unstable-2022-02-11
Date: Wed, 16 Mar 2022 21:18:03 +0000
Message-ID: <164366.rc828459287@nixpkgs.nixlore.dev>
In-Reply-To: <164366.patch.a2903463c9f1@nixpkgs.nixlore.dev>
References: <164366@nixpkgs.nixlore.dev> <164366.patch.a2903463c9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164366#discussion_r828459287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netproc/default.nix b/pkgs/tools/networking/netproc/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "netproc";
> +  version = "unstable-2022-02-11";

Why not https://github.com/berghetti/netproc/releases/tag/0.6.3 ?
