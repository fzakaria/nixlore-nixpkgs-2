From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Add loadLatestSave
Date: Mon, 02 May 2022 20:56:24 +0000
Message-ID: <170912.rc863184342@nixpkgs.nixlore.dev>
In-Reply-To: <170912.rc863047169@nixpkgs.nixlore.dev>
References: <170912@nixpkgs.nixlore.dev> <170912.rc863047169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170912#discussion_r863184342
X-GitHub-Login: SuperSandro2000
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

```suggestion
        default = false;
```
I think the default and what is most mentioned in guides is to load a specific save.
