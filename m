From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: 0.6.2 -> 0.7.0
Date: Tue, 11 Jul 2023 02:24:54 +0000
Message-ID: <242608.rc1259101976@nixpkgs.nixlore.dev>
In-Reply-To: <242608.rc1258881389@nixpkgs.nixlore.dev>
References: <242608@nixpkgs.nixlore.dev> <242608.rc1258881389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242608#discussion_r1259101976
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -15,25 +14,16 @@
> [...]
> -      name = "fix-rust-1.65-compile.patch";
> -      url = "https://github.com/launchbadge/sqlx/commit/2fdf85b212332647dc4ac47e087df946151feedf.patch";
> -      hash = "sha256-5BCuIwmECe9qQrdYll7T+UOGwuTBolWEhKNE7GcZqJw=";
> -    })
> -  ];
> -
> -  cargoSha256 = "sha256-AbA8L7rkyZfKW0vvjyrcW5eU6jGD+zAqIcEUOJmeqJs=";
> +  cargosHash = "sha256-9vbrehtfw6ctIF7uXZPvODx3kkxz+m9h2Uv+2t45I0w=";

Hi @aidalgol
Thank you for the review.
