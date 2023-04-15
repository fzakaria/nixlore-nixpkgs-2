From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 15 Apr 2023 08:15:26 +0000
Message-ID: <224248.rc1167433483@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1162666271@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1162666271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1167433483
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    exec = pname;
> +    icon = pname;
> +    desktopName = pname;
> +    comment = meta.description;
> +    type = "Application";
> +    categories = [ "Game" "LogicGame" ];
> +    startupNotify = false;
> +  };

Are you sure you're checking the same source? Find doesn't find any .desktop anywhere inside.
