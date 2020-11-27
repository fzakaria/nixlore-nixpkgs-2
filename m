From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on darwin
Date: Fri, 27 Nov 2020 12:30:52 +0000
Message-ID: <100748.rc531575306@nixpkgs.nixlore.dev>
In-Reply-To: <100748.rc531574587@nixpkgs.nixlore.dev>
References: <100748@nixpkgs.nixlore.dev> <100748.rc531574587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100748#discussion_r531575306
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
> @@ -1,4 +1,11 @@
> [...]
> +, fetchFromRepoOrCz
> +, darwin
> +, perl
> +, texinfo
> +, which
> +, xcbuild
> +}:
>  with lib;

Yeah I wasn't sure to refactor that since it was the original expression. I agree.
