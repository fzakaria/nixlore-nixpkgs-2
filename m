From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 02 Mar 2021 04:26:38 +0000
Message-ID: <114449.rc585242358@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc584284722@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc584284722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r585242358
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
> @@ -1,53 +1,112 @@
> [...]
> +selfPop (gerbil-support: with gerbil-support; {
> +  inherit POP;
> +
> +  prePackages-unstable =
> +    let names = ["gerbil-libp2p" "smug-gerbil"
> +                 "gerbil-utils" "gerbil-crypto" "gerbil-poo" "gerbil-persist" "gerbil-ethereum"
> +                 "glow-lang"];
> +        pk = name: callPackage "${./.}/${name}.nix" (unpop prePackage-defaults);

I don't understand at all what you mean. What is an "import from store"?
