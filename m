From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Wed, 14 Jun 2023 13:13:37 +0000
Message-ID: <236695.rc1229601028@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225991542@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225991542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1229601028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tiltfive.nix b/nixos/modules/hardware/tiltfive.nix
> @@ -0,0 +1,93 @@
> +{ pkgs, lib, config, ... }:
> +
> +with lib;

> Another less verbose alternative is to substitute from `with lib;` to `inherit (lib) mkXXX mkXXY mkXXZ . . .;`

where you need to maintain a list of used functions which is also not that great.
