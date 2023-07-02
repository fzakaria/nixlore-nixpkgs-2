From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 00:46:51 +0000
Message-ID: <240982.rc1249046860@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.48a4a6bc5f64@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.48a4a6bc5f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249046860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jool.nix b/nixos/tests/jool.nix
> @@ -0,0 +1,250 @@
> [...]
> +  config ? {},
> +  pkgs ? import ../.. { inherit system config; }
> +}:
> +
> +with import ../lib/testing-python.nix { inherit system pkgs; };
> +
> +let
> +  inherit (pkgs) lib;

Can you please use the new syntax?
