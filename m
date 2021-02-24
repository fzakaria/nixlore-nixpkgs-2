From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: Add cargoTestFlags
Date: Wed, 24 Feb 2021 15:03:13 +0000
Message-ID: <114219.rc582033869@nixpkgs.nixlore.dev>
In-Reply-To: <114219.rc581922572@nixpkgs.nixlore.dev>
References: <114219@nixpkgs.nixlore.dev> <114219.rc581922572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114219#discussion_r582033869
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -164,6 +166,9 @@ rustPlatform.buildRustPackage {
>  Please note that the code will be compiled twice here: once in `release` mode
>  for the `buildPhase`, and again in `debug` mode for the `checkPhase`.
>  
> +Test flags, e.g., `--features xxx/yyy`, can be passed to `cargo test` via the
> +`cargoTestFlags` attribute.
> +

is this sufficient?
