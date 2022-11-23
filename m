From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: adopt maintainership of core haskell infra pkgs from peti
Date: Wed, 23 Nov 2022 02:42:52 +0000
Message-ID: <202386.rc1029978300@nixpkgs.nixlore.dev>
In-Reply-To: <202386.rc1029954839@nixpkgs.nixlore.dev>
References: <202386@nixpkgs.nixlore.dev> <202386.rc1029954839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202386#discussion_r1029978300
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -401,9 +393,17 @@ package-maintainers:
> [...]
> +    - distribution-nixpkgs
> +    - hackage-db
> +    - language-nix
> +    - jailbreak-cabal
>      - spacecookie
>      - gopher-proxy
>      # other packages I can help out for
> +    - cabal-install

That hinges on yet another hackage2nix feature atm.
