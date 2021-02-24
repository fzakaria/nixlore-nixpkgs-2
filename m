From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: Add cargoTestFlags
Date: Wed, 24 Feb 2021 12:36:14 +0000
Message-ID: <114219.rc581922572@nixpkgs.nixlore.dev>
In-Reply-To: <114219.patch.6d3479fff7b0@nixpkgs.nixlore.dev>
References: <114219@nixpkgs.nixlore.dev> <114219.patch.6d3479fff7b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114219#discussion_r581922572
X-GitHub-Login: symphorien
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

> i tried it, doesn't compile, since the checkFlags are behind the double dash

the effect of checkFlags could also be explained here
