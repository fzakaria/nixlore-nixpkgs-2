From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixci: 0.1.3 -> 0.2.0
Date: Wed, 27 Sep 2023 06:22:49 +0000
Message-ID: <254996.rc1338096024@nixpkgs.nixlore.dev>
In-Reply-To: <254996.patch.bc477a777bee@nixpkgs.nixlore.dev>
References: <254996@nixpkgs.nixlore.dev> <254996.patch.bc477a777bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254996#discussion_r1338096024
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
> @@ -1,32 +1,37 @@
> [...]
>  , rustPlatform
>  , fetchCrate
> +, fetchFromGitHub
>  , libiconv
>  , openssl
>  , pkg-config
>  , Security
> -, devour-flake

I think `pkgs/tools/nix/devour-flake/default.nix` should be removed, unless there is an other use for it.
