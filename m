From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Add loadLatestSave
Date: Tue, 03 May 2022 19:40:47 +0000
Message-ID: <170912.rc864134308@nixpkgs.nixlore.dev>
In-Reply-To: <170912.rc863047169@nixpkgs.nixlore.dev>
References: <170912@nixpkgs.nixlore.dev> <170912.rc863047169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170912#discussion_r864134308
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -87,6 +87,18 @@ in
>            a new map with default settings will be generated before starting the service.
>          '';
>        };
> +      loadLatestSave = mkOption {
> +        type = types.bool;
> +        default = true;

Most guides assume vanilla, I imagine, which never crashes. But I'm happy to leave it off by default if you think it'll confuse people.
