From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Tue, 14 Jun 2022 17:40:45 +0000
Message-ID: <176892.rc897117942@nixpkgs.nixlore.dev>
In-Reply-To: <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.patch.33f762eecab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r897117942
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/unwrapped.nix b/pkgs/development/compilers/mozart/unwrapped.nix
> @@ -0,0 +1,89 @@
> [...]
> +, tcl
> +, tk
> +}:
> +
> +let stdenv = llvmPackages.stdenv;
> +
> +in stdenv.mkDerivation rec {
> +  pname = "mozart2";

```suggestion
  pname = "mozart2-unwrapped";
```
