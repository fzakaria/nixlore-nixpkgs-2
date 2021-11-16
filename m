From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Tue, 16 Nov 2021 15:06:20 +0000
Message-ID: <146234.rc750367202@nixpkgs.nixlore.dev>
In-Reply-To: <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.patch.3b050bd9c3a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r750367202
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  #   configureFlags = old.configureFlags ++ [
> +  #     "--enable-forth"
> +  #   ];
> +  # });
> +  bootForth = callPackage ./boot-forth.nix { };
> +
> +in stdenv.mkDerivation {
> +  name = "gforth-${version}";

```suggestion
  pname = "gforth";
```
