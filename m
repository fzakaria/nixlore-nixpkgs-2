From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Mon, 14 Feb 2022 16:00:57 +0000
Message-ID: <154981.rc805993590@nixpkgs.nixlore.dev>
In-Reply-To: <154981.rc805349857@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.rc805349857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r805993590
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -7,17 +7,18 @@ in {
>    options.services.lvm = {
>      package = mkOption {
>        type = types.package;
> -      default = if cfg.dmeventd.enable then pkgs.lvm2_dmeventd else pkgs.lvm2;

Oh right. Well, I guess having a vdo test if vdo includes dmevents could indeed be convincing (then if something breaks dmeventd, maybe the issue will be convertible to a test).
