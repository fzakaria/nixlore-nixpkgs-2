From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 17:00:50 +0000
Message-ID: <181242.rc919207291@nixpkgs.nixlore.dev>
In-Reply-To: <181242.rc919181705@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.rc919181705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919207291
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2566,6 +2566,10 @@ self: super: {
>      lsp = self.lsp_1_5_0_0;
>    };
>  
> +  autodocodec-yaml = super.autodocodec-yaml.override {

autodocodec-yaml is already [part of stackage](https://github.com/commercialhaskell/stackage/blob/ab6cd8bc456dd271b3a2c787a888a25e26ebed78/build-constraints.yaml#L4004)
