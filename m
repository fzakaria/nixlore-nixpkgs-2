From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 01:17:41 +0000
Message-ID: <240982.rc1249064745@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249046860@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249046860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249064745
X-GitHub-Login: rnhmjoj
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

Which new syntax?
