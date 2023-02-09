From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 00:19:09 +0000
Message-ID: <215170.rc1100824275@nixpkgs.nixlore.dev>
In-Reply-To: <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1100824275
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    repo = "Structorizer.Desktop";
> +    rev = version;
> +    hash = "sha256-rGyeOcGm6uBplgTjMIOy/xRekfHacwDy9kkMigmRSdk=";
> +  };
> +
> +  nativeBuildInputs = [ jdk11 makeWrapper copyDesktopItems ];
> +
> +  patches = [ ./makeStructorizer.patch ./makeBigJar.patch ];

you could've done this in one patch, but imo you can leave it like that, since there is nothing speaking against separating it either.
