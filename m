From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gvpe: add types
Date: Wed, 27 Jan 2021 19:57:08 +0000
Message-ID: <110886.rc565593704@nixpkgs.nixlore.dev>
In-Reply-To: <110886.patch.56300cfabc3d@nixpkgs.nixlore.dev>
References: <110886@nixpkgs.nixlore.dev> <110886.patch.56300cfabc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110886#discussion_r565593704
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gvpe.nix b/nixos/modules/services/networking/gvpe.nix
> @@ -40,18 +40,20 @@ let
> [...]
> +        type = types.str;
>          description =''
>            GVPE node name
>          '';
>        };
>        configText = mkOption {
>          default = null;
> +        type = types.lines;

```suggestion
        type = types.nullOr types.lines;
```
