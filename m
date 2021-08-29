From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More syncthing options
Date: Sun, 29 Aug 2021 10:01:22 +0000
Message-ID: <136090.rc697989697@nixpkgs.nixlore.dev>
In-Reply-To: <136090.patch.972a3654888f@nixpkgs.nixlore.dev>
References: <136090@nixpkgs.nixlore.dev> <136090.patch.972a3654888f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136090#discussion_r697989697
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -425,6 +434,15 @@ in {
> [...]
>        };
>  
> +      extraFlags = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        example = literalExample ''[ "--reset-deltas" ]'';
> +        description = ''
> +          Extra flags passed to the syncthing command in service definition.

```suggestion
          Extra flags passed to the syncthing command in the service definition.
```
