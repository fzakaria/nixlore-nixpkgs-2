From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naev: 0.5.0 -> 0.10.4
Date: Fri, 03 Mar 2023 17:30:41 +0000
Message-ID: <217863.rc1124794536@nixpkgs.nixlore.dev>
In-Reply-To: <217863.patch.bb45fbc2cdf5@nixpkgs.nixlore.dev>
References: <217863@nixpkgs.nixlore.dev> <217863.patch.bb45fbc2cdf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217863#discussion_r1124794536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/naev/default.nix b/pkgs/games/naev/default.nix
> @@ -1,42 +1,87 @@
> [...]
>      description = "2D action/rpg space game";
>      homepage = "http://www.naev.org";
>      license = lib.licenses.gpl3Plus;
> -    maintainers = with lib.maintainers; [viric];
> +    maintainers = with lib.maintainers; [ viric ];
>      platforms = lib.platforms.linux;
> -    hydraPlatforms = [];
> +    hydraPlatforms = [ ];

```suggestion
```
this was set in https://github.com/ralismark/nixpkgs/commit/c88055e1a2703fbc7dd1d072f273626afe1d6b97 which no longer applies and also does not make really sense here
