From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmu: init at 1.0.3
Date: Sat, 02 Oct 2021 23:13:46 +0000
Message-ID: <140185.rc720740473@nixpkgs.nixlore.dev>
In-Reply-To: <140185.rc720663287@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev> <140185.rc720663287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185#discussion_r720740473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsmu/default.nix b/pkgs/development/libraries/libsmu/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    doxygen
> +  ]
> +  ++ lib.optionals (pythonSupport) [
> +    python
> +    cython
> +    python.pkgs.setuptools
> +  ]
> +  ;

nixpkgs-fmt does not generate the same output for every input.
