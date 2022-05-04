From: "johanjanssens" <johanjanssens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Wed, 04 May 2022 12:02:55 +0000
Message-ID: <168149.rc864750565@nixpkgs.nixlore.dev>
In-Reply-To: <168149.rc861226264@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev> <168149.rc861226264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#discussion_r864750565
X-GitHub-Login: johanjanssens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  version = "4.11.1";
> +   sha256 = "sha256-Rhoa4ny86dwB3e86/1W30AlDGRUDYjK8RusquKF5Izg=";
> +
> +  buildInputs = [ pcre2 ] ++ lib.optionals (!stdenv.isDarwin) [ valgrind ];
> +  internalDeps = lib.optionals (lib.versionOlder php.version "7.4") [ php.extensions.hash ];
> +
> +  doCheck = true;

@etu  Relayed the question to the developers, will get back to you.
