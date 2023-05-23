From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Tue, 23 May 2023 11:29:14 +0000
Message-ID: <232314.rc1202128910@nixpkgs.nixlore.dev>
In-Reply-To: <232314.rc1202109177@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev> <232314.rc1202109177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#discussion_r1202128910
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperscan/default.nix b/pkgs/development/python-modules/pyperscan/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    repo = "pyperscan";
> +    rev = "v${version}";
> +    hash = "sha256-ioNGEmWy+lEzazF1RzMFS06jYLNYll3QSlWAF0AoU7Y=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;
> +  };

Sound good. Done.
