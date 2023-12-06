From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Wed, 06 Dec 2023 23:53:40 +0000
Message-ID: <258614.rc1418129568@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418129568
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -0,0 +1,399 @@
> [...]
> +      (gitRelease != null)
> +      (officialRelease != null))
> +    ("must specify `gitRelease` or `officialRelease`" +
> +      (lib.optionalString (gitRelease != null) " — not both"));
> +let
> +  monorepoSrc' = monorepoSrc;
> +in let
> +  releaseInfo = if gitRelease != null then rec {

The 40+ lines below has been dropped in #268812.
