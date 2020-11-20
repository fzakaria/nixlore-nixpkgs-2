From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] Update Haskell package set to Stackage Nightly (plus other fixes)
Date: Fri, 20 Nov 2020 21:29:51 +0000
Message-ID: <103740.c731416898@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740#issuecomment-731416898
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about this quickfix:

```nix
  # in all-packages.nix
  cachix = haskell.lib.justStaticExecutables haskell.packages.ghc883.cachix;
```

this builds for me and might be good enough perhaps?
