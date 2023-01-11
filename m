From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlfmt: init at 1.0.0
Date: Wed, 11 Jan 2023 22:25:55 +0000
Message-ID: <210163.rc1067517351@nixpkgs.nixlore.dev>
In-Reply-To: <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
References: <210163@nixpkgs.nixlore.dev> <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210163#discussion_r1067517351
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/smlfmt/default.nix b/pkgs/development/tools/smlfmt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-7CTfMiEvuOena5SOE0qKpFPq6ARxmkE6d+loznZNbC0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ mlton ];
> +
> +  buildPhase = ''

The default `buildPhase` runs `make` so this isn't needed.
