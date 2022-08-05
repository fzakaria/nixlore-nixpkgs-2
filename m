From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Fri, 05 Aug 2022 19:36:52 +0000
Message-ID: <182206.rc939168983@nixpkgs.nixlore.dev>
In-Reply-To: <182206.rc939110549@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.rc939110549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r939168983
X-GitHub-Login: timhae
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

Unfortunately no, at least none that I know of.
