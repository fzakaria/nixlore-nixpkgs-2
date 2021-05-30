From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sun, 30 May 2021 14:26:24 +0000
Message-ID: <123896.rc642084258@nixpkgs.nixlore.dev>
In-Reply-To: <123896.patch.b8448def21e5@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.patch.b8448def21e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r642084258
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/pantalaimon-options.nix b/nixos/modules/services/matrix/pantalaimon-options.nix
> @@ -0,0 +1,118 @@
> [...]
> +      '';
> +    };
> +
> +    dataPath = mkOption {
> +      type = types.path;
> +      default = "/var/lib/pantalaimon-${name}";
> +      description = ''
> +        The directory where <literal>pantalaimon</literal> should store e.g. the database file in.

```suggestion
        The directory where <literal>pantalaimon</literal> should store its state such as the database file.
```
