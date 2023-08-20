From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] textual-paint: init at 0.1.0
Date: Sun, 20 Aug 2023 19:42:46 +0000
Message-ID: <249623.rc1299426223@nixpkgs.nixlore.dev>
In-Reply-To: <249623.patch.7cd096dbc5a5@nixpkgs.nixlore.dev>
References: <249623@nixpkgs.nixlore.dev> <249623.patch.7cd096dbc5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249623#discussion_r1299426223
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/textual-paint/default.nix b/pkgs/applications/graphics/textual-paint/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "textual-paint";
> +    rev = "v${version}";
> +    hash = "sha256-ubBWK4aoa9+wyUED7CmWwjknWsWauR/mkurDgkKDiY8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    python.pkgs.setuptools
> +    python.pkgs.pythonRelaxDepsHook

Is this still being used? (I think it requires either a pythonRelaxDeps or pythonRemoveDeps attribute as well to take effect.)
