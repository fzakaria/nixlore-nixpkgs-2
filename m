From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: install bash completion script
Date: Sat, 27 Jun 2020 19:49:17 +0000
Message-ID: <91641.rc446561081@nixpkgs.nixlore.dev>
In-Reply-To: <91641.rc446489615@nixpkgs.nixlore.dev>
References: <91641@nixpkgs.nixlore.dev> <91641.rc446489615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91641#discussion_r446561081
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -38,6 +38,9 @@ rustPlatform.buildRustPackage {
>        --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
>  
>      installManPage src/tools/cargo/src/etc/man/*
> +
> +    installShellCompletion --bash --name cargo \
> +      src/tools/cargo/src/etc/cargo.bashcomp.sh

Added in the other PR.
