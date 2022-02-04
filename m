From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-conduit: 0.2.0 -> 0.3.0
Date: Fri, 04 Feb 2022 19:25:02 +0000
Message-ID: <158151.rc799752113@nixpkgs.nixlore.dev>
In-Reply-To: <158151.patch.57db7bcdd660@nixpkgs.nixlore.dev>
References: <158151@nixpkgs.nixlore.dev> <158151.patch.57db7bcdd660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158151#discussion_r799752113
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -86,6 +86,15 @@ in
> [...]
>                '';
>              };
> +            global.database_backend = mkOption {
> +              type = types.enum [ "sqlite" "rocksdb" ];
> +              default = "sqlite";
> +              example = "rocksdb";
> +              description = ''
> +                The database backend for the service. Switching it to an existing

```suggestion
                The database backend for the service. Switching it on an existing
```
