From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 08:58:39 +0000
Message-ID: <186276.rc957062265@nixpkgs.nixlore.dev>
In-Reply-To: <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.patch.5287f1446fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957062265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +
> +#
> +# The idea behind: Use it mostly like rustPlatform.buildRustPackage and so
> +# we hand most of the arguments down.
> +#
> +# The only additional argument is `postgresql`.
> +# You need to assign the targeted postgresql package to this argument.
> +#

```suggestion
# The idea behind: Use it mostly like rustPlatform.buildRustPackage and so
# we hand most of the arguments down.
#
# The only additional argument is `postgresql`.
# You need to assign the targeted postgresql package to this argument.
```
