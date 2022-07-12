From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 16:31:24 +0000
Message-ID: <181242.rc919179925@nixpkgs.nixlore.dev>
In-Reply-To: <181242.r1036126572@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.r1036126572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919179925
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -156,11 +156,6 @@ self: super: {
>    }) (doJailbreak super.hpack);
>  
>    validity = pkgs.lib.pipe super.validity [
> -    # head.hackage patch
> -    (appendPatch (pkgs.fetchpatch {

Addressed in 72eb38a823b851cb62cc8e1922f043866a96c581 in more complete manner.
