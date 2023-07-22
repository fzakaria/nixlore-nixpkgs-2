From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dbt: init at 1.5.3
Date: Sat, 22 Jul 2023 18:54:02 +0000
Message-ID: <243415.rc1271332047@nixpkgs.nixlore.dev>
In-Reply-To: <243415.patch.9ae3fb40e31e@nixpkgs.nixlore.dev>
References: <243415@nixpkgs.nixlore.dev> <243415.patch.9ae3fb40e31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243415#discussion_r1271332047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbt-extractor/default.nix b/pkgs/development/python-modules/dbt-extractor/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    libiconv
> +  ];
> +
> +  # no python tests exist
> +  dontUseSetuptoolsCheck = true;

Wouldn't we want to use doCheck = false ?
