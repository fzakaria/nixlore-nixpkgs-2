From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Tue, 12 Jul 2022 16:33:28 +0000
Message-ID: <181242.rc919181705@nixpkgs.nixlore.dev>
In-Reply-To: <181242.patch.debde0dfbe27@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev> <181242.patch.debde0dfbe27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#discussion_r919181705
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2566,6 +2566,10 @@ self: super: {
>      lsp = self.lsp_1_5_0_0;
>    };
>  
> +  autodocodec-yaml = super.autodocodec-yaml.override {

Can you suggest upstream (and link the issue) that they use stackage, so we don't have to carry this override indefinitely.
