From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zen tweaks
Date: Mon, 29 Nov 2021 10:27:50 +0000
Message-ID: <147232.rc758226595@nixpkgs.nixlore.dev>
In-Reply-To: <147232.rc756827323@nixpkgs.nixlore.dev>
References: <147232@nixpkgs.nixlore.dev> <147232.rc756827323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147232#discussion_r758226595
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/cfs-zen-tweaks.nix b/nixos/modules/programs/cfs-zen-tweaks.nix
> @@ -0,0 +1,28 @@
> +# CFS Zen Tweaks
> +
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

Why? Does it make a difference in evaluation time?
