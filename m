From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add phpExtensions{ssh2,msgpack}
Date: Mon, 13 Mar 2023 10:48:17 +0000
Message-ID: <220814.rc1133747106@nixpkgs.nixlore.dev>
In-Reply-To: <220814.rc1133470484@nixpkgs.nixlore.dev>
References: <220814@nixpkgs.nixlore.dev> <220814.rc1133470484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220814#discussion_r1133747106
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  meta = with lib; {
> +      changelog = "https://pecl.php.net/package-info.php?package=ssh2&version=${version}";
> +      description = "PHP bindings for the libssh2 library";
> +      license = licenses.php301;
> +      homepage = "https://github.com/php/pecl-networking-ssh2";
> +      maintainers = teams.php.members ++ [ maintainers.ostrolucky ];
> +    };

There is no consensus on the codestyle, there are multiple tools:
- [nixfmt](https://github.com/serokell/nixfmt)
- [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt)
- [alejandra](https://github.com/kamadorueda/alejandra)

What I would advise in this case is to get inspiration from what's already existing.
