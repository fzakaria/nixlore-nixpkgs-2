From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocaml: add unsafe string support
Date: Thu, 12 Jan 2023 13:18:08 +0000
Message-ID: <210138.rc1068111046@nixpkgs.nixlore.dev>
In-Reply-To: <210138.rc1067608681@nixpkgs.nixlore.dev>
References: <210138@nixpkgs.nixlore.dev> <210138.rc1067608681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210138#discussion_r1068111046
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
> @@ -59,6 +61,7 @@ stdenv.mkDerivation (args // {
>    ++ optional aflSupport (flags "--with-afl" "-afl-instrument")
>    ++ optional flambdaSupport (flags "--enable-flambda" "-flambda")
>    ++ optional spaceTimeSupport (flags "--enable-spacetime" "-spacetime")
> +  ++ optional unsafeStringSupport "--disable-force-safe-string DEFAULT_STRING=unsafe"

Done.
