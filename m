From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixci: init at 0.1.3
Date: Tue, 25 Jul 2023 03:50:22 +0000
Message-ID: <244487.rc1272967060@nixpkgs.nixlore.dev>
In-Reply-To: <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
References: <244487@nixpkgs.nixlore.dev> <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244487#discussion_r1272967060
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/devour-flake/default.nix b/pkgs/tools/nix/devour-flake/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +...
> +}:
> +
> +let
> +  devour-flake = fetchFromGitHub {
> +    owner = "srid";
> +    repo = "devour-flake";
> +    rev = "v2";

The commit log should be: `devour-flake: init at 2`
