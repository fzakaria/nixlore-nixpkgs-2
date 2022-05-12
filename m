From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhs2tex: Add to top-level
Date: Thu, 12 May 2022 11:02:19 +0000
Message-ID: <169419.rc871245828@nixpkgs.nixlore.dev>
In-Reply-To: <169419.rc871230039@nixpkgs.nixlore.dev>
References: <169419@nixpkgs.nixlore.dev> <169419.rc871230039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169419#discussion_r871245828
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12831,6 +12831,8 @@ with pkgs;
>  
>    stylish-cabal = haskell.lib.compose.justStaticExecutables haskellPackages.stylish-cabal;
>  
> +  lhs2tex = haskellPackages.lhs2tex;

I tried that and got the same content in the closure, presumably because it only builds a binary in the first place? Therefore I did not use this function, so that accessing it via top level and via haskellPackages yield the same derivation. But let me double check maybe…
