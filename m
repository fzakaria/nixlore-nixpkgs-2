From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Haskell package `lsp_2_1_0_0` on `master`
Date: Sat, 19 Aug 2023 03:39:34 +0000
Message-ID: <250091.c1684747017@nixpkgs.nixlore.dev>
In-Reply-To: <250091@nixpkgs.nixlore.dev>
References: <250091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250091#issuecomment-1684747017
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `lsp` on `haskell-updates` is version `1.6.0.0`:

https://github.com/NixOS/nixpkgs/blob/f6d36e44ca1ee957ce6f1c130c9c68f10bf00f5d/pkgs/development/haskell-modules/hackage-packages.nix#L190939-L190950

There is also
```
  "lsp_2_1_0_0" = callPackage
```
I will try to connect `hls-plugin-api` to that.
