From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Mon, 14 Feb 2022 09:38:56 +0000
Message-ID: <154981.rc805658167@nixpkgs.nixlore.dev>
In-Reply-To: <154981.rc805349857@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.rc805349857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r805658167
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

Well, I am not sure what dmeventd does, but it seems plausible that when it enabled you need to use a build of LVM that includes it…
