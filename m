From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 19:39:22 +0000
Message-ID: <181242.rc919345030@nixpkgs.nixlore.dev>
In-Reply-To: <181242.rc919179925@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.rc919179925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919345030
X-GitHub-Login: DavHau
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

I reverted that change
