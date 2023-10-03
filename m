From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] haskellPackages: update stackage and hackage
Date: Tue, 03 Oct 2023 13:22:05 +0000
Message-ID: <255037.rc1344099128@nixpkgs.nixlore.dev>
In-Reply-To: <255037.rc1342341461@nixpkgs.nixlore.dev>
References: <255037@nixpkgs.nixlore.dev> <255037.rc1342341461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255037#discussion_r1344099128
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
> @@ -272,4 +272,12 @@ self: super: {
>  
>    # The curl executable is required for withApplication tests.
>    warp_3_3_28 = addTestToolDepend pkgs.curl super.warp_3_3_28;
> +
> +  # The NCG backend for aarch64 generates invalid jumps in some situations,

Indeed, I'll procure a fix.
