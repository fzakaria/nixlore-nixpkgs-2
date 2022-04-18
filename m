From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: init at 5.7.15
Date: Mon, 18 Apr 2022 23:28:31 +0000
Message-ID: <169120.rc852481537@nixpkgs.nixlore.dev>
In-Reply-To: <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
References: <169120@nixpkgs.nixlore.dev> <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169120#discussion_r852481537
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    sha256 = "sha256-1j4QkE33UcTzM06qAjk1/PyK5uNA7E/kyDe3bZcFKUM=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ ncurses6 ];
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''

Don't forget the `runHook preInstall` and `runHook postInstall` decorations.
