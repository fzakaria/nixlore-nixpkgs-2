From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_haskellPackages.Agda:_Fix_build_for_ghc_8.10.2_?= =?utf-8?q?=E2=86=92_8.10.3_upgrade?=
Date: Mon, 28 Dec 2020 00:32:52 +0000
Message-ID: <107695.rc549181291@nixpkgs.nixlore.dev>
In-Reply-To: <107695.patch.afcafd470b30@nixpkgs.nixlore.dev>
References: <107695@nixpkgs.nixlore.dev> <107695.patch.afcafd470b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107695#discussion_r549181291
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
> @@ -98,4 +98,10 @@ self: super: {
> 
>    # Break out of "Cabal < 3.2" constraint.
>    stylish-haskell = doJailbreak super.stylish-haskell;
> +
> +  # Agda 2.6.1.2 only declares a transformers dependency for ghc < 8.10.3.

```suggestion
  # Agda 2.6.1.2 only declares a transformers dependency for ghc < 8.10.3.
  # https://github.com/agda/agda/issues/5109
```
