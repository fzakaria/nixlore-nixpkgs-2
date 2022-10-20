From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-show-asm: unbreak on darwin
Date: Thu, 20 Oct 2022 07:09:44 +0000
Message-ID: <196861.rc1000225395@nixpkgs.nixlore.dev>
In-Reply-To: <196861.patch.0a66a6bbe222@nixpkgs.nixlore.dev>
References: <196861@nixpkgs.nixlore.dev> <196861.patch.0a66a6bbe222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196861#discussion_r1000225395
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-show-asm/default.nix b/pkgs/development/tools/rust/cargo-show-asm/default.nix
> @@ -1,13 +1,16 @@
> [...]
> -, pkg-config
> +, fetchFromGitHub
> +, curl
>  , installShellFiles
> +, pkg-config
>  , openssl
> +, stdenv
> +, darwin

I'm against reordering the existing one before a tree-wide enforced formatting spec.
