From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regpg: init at 1.11
Date: Sat, 25 Jun 2022 13:18:52 +0000
Message-ID: <178526.rc906680706@nixpkgs.nixlore.dev>
In-Reply-To: <178526.rc906680115@nixpkgs.nixlore.dev>
References: <178526@nixpkgs.nixlore.dev> <178526.rc906680115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178526#discussion_r906680706
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/regpg/default.nix b/pkgs/tools/security/regpg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    sha256 = "9492edfa89d044c37a72f48e5753c0054fdf7f1100c834c8eadf518ce93d0d1c";
> +    leaveDotGit = true;
> +  };
> +
> +  builder = builtins.toFile "builder.sh" ''
> +    source $stdenv/setup
> +
> +    export PATH="$git/bin:$perl/bin:$PATH"

with the default builder this will be entirely redundant
