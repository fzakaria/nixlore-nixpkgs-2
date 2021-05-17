From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Mon, 17 May 2021 07:51:23 +0000
Message-ID: <123208.rc633299366@nixpkgs.nixlore.dev>
In-Reply-To: <123208.rc633140493@nixpkgs.nixlore.dev>
References: <123208@nixpkgs.nixlore.dev> <123208.rc633140493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208#discussion_r633299366
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-alignments/default.nix b/pkgs/development/python-modules/spacy-alignments/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    setuptools-rust
> +  ] ++ (with rustPlatform; [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.cargo
> +    rustPlatform.rust.rustc

Whoops. Forgot to strip the prefixes. Fixed now!
