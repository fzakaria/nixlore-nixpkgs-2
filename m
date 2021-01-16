From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:43:04 +0000
Message-ID: <108562.rc558778915@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558615468@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558615468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558778915
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -90,121 +92,147 @@ let
> [...]
> +      "--with-lapack=lapack"
> +      (if use64BitIdx then "--enable-64" else "--disable-64")
> +    ]
>      ++ stdenv.lib.optionals stdenv.isDarwin [ "--enable-link-all-dependencies" ]
>      ++ stdenv.lib.optionals enableReadline [ "--enable-readline" ]
>      ++ stdenv.lib.optionals stdenv.isDarwin [ "--with-x=no" ]
>      ++ stdenv.lib.optionals enableQt [ "--with-qt=5" ]
>      ++ stdenv.lib.optionals enableJIT [ "--enable-jit" ]

Ping @doronbehar and @7c6f434c.
