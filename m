From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cryptonite: disable tests on aarch32
Date: Wed, 20 Jul 2022 12:20:01 +0000
Message-ID: <182194.rc925538153@nixpkgs.nixlore.dev>
In-Reply-To: <182194.rc925526921@nixpkgs.nixlore.dev>
References: <182194@nixpkgs.nixlore.dev> <182194.rc925526921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182194#discussion_r925538153
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
> @@ -116,4 +116,6 @@ self: super: {
>  } // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch32 {
>    # AARCH32-SPECIFIC OVERRIDES
>  
> +  # KAT/ECB/D2 test segfaults on armv7l

https://github.com/haskell-crypto/cryptonite/issues/367
