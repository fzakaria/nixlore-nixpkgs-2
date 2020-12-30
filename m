From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add persistent and randomizeDelaySec options
Date: Wed, 30 Dec 2020 16:28:40 +0000
Message-ID: <107959.rc550252134@nixpkgs.nixlore.dev>
In-Reply-To: <107959.rc550251971@nixpkgs.nixlore.dev>
References: <107959@nixpkgs.nixlore.dev> <107959.rc550251971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107959#discussion_r550252134
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -21,13 +21,45 @@ in
>        };
>  
>        dates = mkOption {
> -        default = "03:15";
>          type = types.str;
> +        default = "weekly";
> +        example = "03:15";

Or if you do change it, please document it in https://github.com/NixOS/nixpkgs/blob/7b968c79a15796c524b75a0e43d643e36aa10e97/nixos/doc/manual/release-notes/rl-2103.xml#L86.
