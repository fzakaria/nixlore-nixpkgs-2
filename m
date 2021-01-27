From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gvpe: add types
Date: Wed, 27 Jan 2021 19:57:27 +0000
Message-ID: <110886.rc565593899@nixpkgs.nixlore.dev>
In-Reply-To: <110886.patch.56300cfabc3d@nixpkgs.nixlore.dev>
References: <110886@nixpkgs.nixlore.dev> <110886.patch.56300cfabc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110886#discussion_r565593899
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gvpe.nix b/nixos/modules/services/networking/gvpe.nix
> @@ -72,26 +74,30 @@ in
> [...]
>          example = "/root/my-gvpe-conf";
>          description = ''
>            GVPE config file, if already present
>          '';
>        };
>        ipAddress = mkOption {
>          default = null;
> +        type = types.str;

```suggestion
        type = types.nullOr types.str;
```
