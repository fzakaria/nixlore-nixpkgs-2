From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Fri, 05 Aug 2022 18:49:10 +0000
Message-ID: <182206.rc939110549@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r939110549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,176 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStartPre = ''
> +          ${pkgs.steamcmd}/bin/steamcmd \
> +          +force_install_dir ${varLibStateDir} \
> +          +login anonymous \
> +          +app_update 1829350 \
> +          +quit

That is really ugly and really statefull. Don't they have another download method?
