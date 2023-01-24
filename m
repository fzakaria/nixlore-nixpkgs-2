From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Tue, 24 Jan 2023 12:37:44 +0000
Message-ID: <209536.rc1085258485@nixpkgs.nixlore.dev>
In-Reply-To: <209536.patch.8c01b12d1821@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev> <209536.patch.8c01b12d1821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#discussion_r1085258485
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -0,0 +1,281 @@
> [...]
> +    then null
> +    else pkgs.bintools
> +, darwin
> +, libxcrypt
> +}:
> +
> +let
> +  release_version = "15.0.6";

update to 15.0.7
