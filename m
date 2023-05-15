From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3: add some modules
Date: Mon, 15 May 2023 20:39:10 +0000
Message-ID: <230370.rc1194340319@nixpkgs.nixlore.dev>
In-Reply-To: <230370.rc1192618286@nixpkgs.nixlore.dev>
References: <230370@nixpkgs.nixlore.dev> <230370.rc1192618286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230370#discussion_r1194340319
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-python-client/default.nix b/pkgs/development/python-modules/openapi-python-client/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-R/mG9DSUogNSHqAeBfdxL2HUvkHNu9kMJuFcu6G7kLs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    pyyaml
> +    typer
> +    autoflake

Fixed.
