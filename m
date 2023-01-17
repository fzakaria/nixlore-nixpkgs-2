From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/goeland: init
Date: Tue, 17 Jan 2023 01:08:48 +0000
Message-ID: <206099.rc1071657452@nixpkgs.nixlore.dev>
In-Reply-To: <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
References: <206099@nixpkgs.nixlore.dev> <206099.patch.dbbb062d479e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206099#discussion_r1071657452
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,59 @@
> [...]
> +      description = mdDoc ''
> +        Configuration of goeland.
> +        See the [example config file](https://github.com/slurdge/goeland/blob/master/cmd/asset/config.default.toml) for the available options.
> +      '';
> +      default = { };
> +      type = types.submodule {
> +        freeformType = tomlFormat.type;
> +      };

```suggestion
      type = tomlFormat.type;
```

Maybe just this?
