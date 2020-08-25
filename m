From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsodium: feed c2hs dependency
Date: Tue, 25 Aug 2020 10:57:37 +0000
Message-ID: <96266.rc476359951@nixpkgs.nixlore.dev>
In-Reply-To: <96266.rc476357231@nixpkgs.nixlore.dev>
References: <96266@nixpkgs.nixlore.dev> <96266.rc476357231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96266#discussion_r476359951
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -158089,14 +158089,15 @@ self: {
>  
>    "libsodium" = callPackage
>      ({ mkDerivation, base, hedgehog, libsodium, tasty, tasty-hedgehog
> -     , tasty-hunit
> +     , tasty-hunit, c2hs

Oh shoot! I did not realize this file was generated.

Let me analyze what's going on.
