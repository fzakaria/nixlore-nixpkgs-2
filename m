From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmu: init at 1.0.3
Date: Sat, 02 Oct 2021 10:48:31 +0000
Message-ID: <140185.rc720663287@nixpkgs.nixlore.dev>
In-Reply-To: <140185.patch.095e30be0f11@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev> <140185.patch.095e30be0f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185#discussion_r720663287
X-GitHub-Login: risicle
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

The formatting here is all kinds of weird. It's probably easier for you to just run `nixpkgs-fmt` on this rather than me direct you the precise changes.
