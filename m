From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Tue, 14 Jun 2022 17:43:35 +0000
Message-ID: <176892.rc897120418@nixpkgs.nixlore.dev>
In-Reply-To: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r897120418
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
> @@ -1,91 +1,31 @@
> [...]
> -, llvmPackages_5
> -, gmp
>  , emacs
> -, jre_headless
> -, tcl
> -, tk
> +, makeWrapper
> +, installDesktop ? false

I don't think we need a flag for this. Pretty sure there's no downside to having desktop support by default
