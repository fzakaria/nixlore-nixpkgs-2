From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: 0.17.0 -> 1.0.2
Date: Fri, 02 Apr 2021 16:27:36 +0000
Message-ID: <118303.rc606312126@nixpkgs.nixlore.dev>
In-Reply-To: <118303.rc606169028@nixpkgs.nixlore.dev>
References: <118303@nixpkgs.nixlore.dev> <118303.rc606169028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118303#discussion_r606312126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -8,25 +8,25 @@
> [...]
>    nativeBuildInputs = [ cmake pkg-config ];
>  
>    # Since wasmer 0.17 no backends are enabled by default. Backends are now detected
>    # using the [makefile](https://github.com/wasmerio/wasmer/blob/master/Makefile).
>    # Enabling cranelift as this used to be the old default. At least one backend is
>    # needed for the run subcommand to work.
> -  cargoBuildFlags = [ "--features" "backend-cranelift" ];
> +  # cargoBuildFlags = [ "--features" "backend-cranelift" ];

How big the overhead of just enabling all features?
