From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Mon, 01 Nov 2021 13:22:43 +0000
Message-ID: <143756.rc740206084@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739876872@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739876872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r740206084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/z.nix b/nixos/modules/programs/z.nix
> @@ -0,0 +1,109 @@
> +with builtins;
> +{ config, lib, pkgs, ... }:
> +  let

The coding style in nixpkgs always puts inputs first before and with.
