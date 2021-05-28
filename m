From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamemode: init at 1.6.1
Date: Fri, 28 May 2021 12:24:38 +0000
Message-ID: <123433.rc641507538@nixpkgs.nixlore.dev>
In-Reply-To: <123433.rc640597345@nixpkgs.nixlore.dev>
References: <123433@nixpkgs.nixlore.dev> <123433.rc640597345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123433#discussion_r641507538
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gamemode.nix b/nixos/modules/programs/gamemode.nix
> @@ -0,0 +1,90 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    systemd = {
> +      packages = [ pkgs.gamemode ];
> +      user.services.gamemoded.serviceConfig = {
> +        Environment = [

Thank you! I didn't know that existed. It's definitely a better approach.
