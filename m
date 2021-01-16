From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:20:28 +0000
Message-ID: <108562.rc558768070@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558614865@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558614865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558768070
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -90,121 +92,147 @@ let
> [...]
> +    ++ stdenv.lib.optionals (sundials != null) [ sundials ]
> +    ++ stdenv.lib.optionals (gnuplot != null) [ gnuplot ]
> +    ++ stdenv.lib.optionals (python != null) [ python ]
> +    ++ stdenv.lib.optionals (!stdenv.isDarwin) [ libGL libGLU libX11 ]
> +    ++ stdenv.lib.optionals stdenv.isDarwin [
> +      libiconv
> +      darwin.apple_sdk.frameworks.Accelerate
> +      darwin.apple_sdk.frameworks.Cocoa

Ping @doronbehar and @7c6f434c.
