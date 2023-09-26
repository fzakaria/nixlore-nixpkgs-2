From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 09:37:30 +0000
Message-ID: <257357.rc1336928025@nixpkgs.nixlore.dev>
In-Reply-To: <257357.patch.3dbd37f5ecb7@nixpkgs.nixlore.dev>
References: <257357@nixpkgs.nixlore.dev> <257357.patch.3dbd37f5ecb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257357#discussion_r1336928025
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm-nm/package.nix b/pkgs/by-name/sl/slurm-nm/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "upstream/${version}";
> +    hash = "sha256-w77SIXFctMwwNw9cQm0HQaEaMs/5NXQjn1LpvkpCCB8=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config meson ninja ];
> +  buildInputs = [ ncurses ];
> +
> +

```suggestion
```
just a really small formatting nitpick looks good to me except for that
