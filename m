From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sun, 27 Sep 2020 11:33:21 +0000
Message-ID: <98785.rc495563386@nixpkgs.nixlore.dev>
In-Reply-To: <98785.rc495488057@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.rc495488057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495563386
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -1,37 +1,43 @@
> [...]
> +{ clang
>  , fetchFromGitHub
> +, llvmPackages
> +, protobuf
>  , rustPlatform
> -, pkgconfig
> -, openssl
> +, stdenv

Updated and rebased.
