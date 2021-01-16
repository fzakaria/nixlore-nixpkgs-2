From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:43:06 +0000
Message-ID: <108562.rc558778938@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558615290@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558615290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558778938
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -90,121 +92,147 @@ let
> [...]
>  
> -  enableParallelBuilding = true;
> +    enableParallelBuilding = true;
>  
> -  # See https://savannah.gnu.org/bugs/?50339
> -  F77_INTEGER_8_FLAG = if use64BitIdx then "-fdefault-integer-8" else "";
> +    # See https://savannah.gnu.org/bugs/?50339
> +    F77_INTEGER_8_FLAG = if use64BitIdx then "-fdefault-integer-8" else "";

Ping @doronbehar and @7c6f434c.
