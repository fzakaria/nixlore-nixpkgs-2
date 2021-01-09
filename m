From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 13:50:19 +0000
Message-ID: <108562.rc554429531@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.64bacd1be6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554429531
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
> @@ -0,0 +1,58 @@
> [...]
> +      portaudio = pkgs.portaudio;
> +      jre = pkgs.jre;
> +    };
> +
> +    signal = callPackage ../development/octave-modules/signal { };
> +
> +    symbolic = callPackage ../development/octave-modules/symbolic {
> +      # Need to use sympy 1.5.1 for https://github.com/cbm755/octsympy/issues/1023

The comment should be in `symbolic/default.nix`.
