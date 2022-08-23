From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Tue, 23 Aug 2022 22:42:07 +0000
Message-ID: <183051.rc953167040@nixpkgs.nixlore.dev>
In-Reply-To: <183051.rc952913568@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev> <183051.rc952913568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#discussion_r953167040
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -17,97 +17,96 @@
> [...]
> -    absl-py
> -    numpy
> -    opt-einsum
> -    scipy
> -    typing-extensions
> -  ];
> +    # tests have dependency cycle: jax -> etils -> jax
> +    doCheck = false;

Resolved (https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1224954563)
