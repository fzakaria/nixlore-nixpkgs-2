From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default nix.settings.max-jobs to 1
Date: Fri, 04 Nov 2022 15:57:23 +0000
Message-ID: <199491.rc1014207439@nixpkgs.nixlore.dev>
In-Reply-To: <199491.rc1013816246@nixpkgs.nixlore.dev>
References: <199491@nixpkgs.nixlore.dev> <199491.rc1013816246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199491#discussion_r1014207439
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -484,12 +484,11 @@ in
>            options = {
>              max-jobs = mkOption {
>                type = types.either types.int (types.enum [ "auto" ]);
> -              default = "auto";
> +              default = "1";

Thanks, changed
