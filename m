From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypika: init at 0.48.9
Date: Mon, 10 Jul 2023 08:49:02 +0000
Message-ID: <242556.rc1257928853@nixpkgs.nixlore.dev>
In-Reply-To: <242556.patch.f2699a0ae5c7@nixpkgs.nixlore.dev>
References: <242556@nixpkgs.nixlore.dev> <242556.patch.f2699a0ae5c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242556#discussion_r1257928853
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypika/default.nix b/pkgs/development/python-modules/pypika/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    parameterized
> +    unittestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "PyPika is a python SQL query builder that exposes the full richness of the SQL language using a syntax that reflects the resulting query. PyPika excels at all sorts of SQL queries but is especially useful for data analysis";

```suggestion
    description = "A python SQL query builder";
```
It may be a bit long for description.
https://nixos.org/manual/nixpkgs/stable/#var-meta-description
