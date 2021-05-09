From: "Stupremee" <Stupremee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo-binutils: add explanation
Date: Sun, 09 May 2021 14:15:19 +0000
Message-ID: <122325.rc628896485@nixpkgs.nixlore.dev>
In-Reply-To: <122325.patch.ce671c1d79ae@nixpkgs.nixlore.dev>
References: <122325@nixpkgs.nixlore.dev> <122325.patch.ce671c1d79ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122325#discussion_r628896485
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-binutils/default.nix b/pkgs/development/tools/rust/cargo-binutils/default.nix
> @@ -5,23 +5,28 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      cp ${./Cargo.lock} $out/Cargo.lock
> +    '';
>  
>    cargoSha256 = "sha256-Zrl269PacPi81TrGTIDzmVndgGY5i5lYyspiOj43rpw=";
>  
>    meta = with lib; {
> -    description = "Cargo subcommands to invoke the LLVM tools shipped with the Rust toolchain";
> +    description = ''

Isn't there even a `longDescription` field? That may be more fitting
