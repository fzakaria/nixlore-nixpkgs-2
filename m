From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Mon, 16 May 2022 23:53:06 +0000
Message-ID: <171577.rc874244786@nixpkgs.nixlore.dev>
In-Reply-To: <171577.rc874181582@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.rc874181582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r874244786
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    repo = "playwright-python";
> +    rev = "v${version}";
> +    sha256 = "sha256-+q95w1UMCEZeYeXvlLagixUAROakdJFrIBy1rPMyYZc=";
> +  };
> +
> +  format = "pyproject";
> +
> +  playwright-driver = stdenv.mkDerivation {

I had it separate initially, however because they both rely on the version being the same, I thought it made more sense to keep them in same file so I could "inherit" the version.
