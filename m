From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/teeworlds: migrate to rfc42 settings
Date: Tue, 24 Jan 2023 18:21:43 +0000
Message-ID: <185492.rc1085720594@nixpkgs.nixlore.dev>
In-Reply-To: <185492.patch.f831afe48c4e@nixpkgs.nixlore.dev>
References: <185492@nixpkgs.nixlore.dev> <185492.patch.f831afe48c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185492#discussion_r1085720594
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/teeworlds.nix b/nixos/modules/services/games/teeworlds.nix
> @@ -1,96 +1,116 @@
> -{ config, lib, pkgs, ... }:
> +{ config, lib, options, pkgs, ... }:

Unused
