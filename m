From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document `stdenv.mkDerivation`
Date: Mon, 09 Oct 2023 20:48:01 +0000
Message-ID: <260002.rc1350775352@nixpkgs.nixlore.dev>
In-Reply-To: <260002.rc1350447457@nixpkgs.nixlore.dev>
References: <260002@nixpkgs.nixlore.dev> <260002.rc1350447457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260002#discussion_r1350775352
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -4,7 +4,92 @@ The standard build environment in the Nix Packages collection provides an enviro
> [...]
> +, checkInputs                       ? []
> +, installCheckInputs                ? []
> +, nativeCheckInputs                 ? []
> +, nativeInstallCheckInputs          ? []
> +
> +# Configure Phase
> +, configureFlags ? []
> +, cmakeFlags ? []

Many of these vars should not be here, but in the setup hooks...
