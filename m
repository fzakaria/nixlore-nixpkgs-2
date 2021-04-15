From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] place-cursor-at: init at 1.0.1
Date: Thu, 15 Apr 2021 16:28:22 +0000
Message-ID: <118845.c820563992@nixpkgs.nixlore.dev>
In-Reply-To: <118845@nixpkgs.nixlore.dev>
References: <118845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118845#issuecomment-820563992
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann for some reason it fails:

``` sh
nix run -I nixpkgs=. nixpkgs.place-cursor-at -c place-cursor-at
```
```
error: anonymous function at .../nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:13:1 called with unexpected argument 'mkDerivation', at .../nixpkgs/lib/customisation.nix:69:16
```

I just took the flags that `justStaticExecutables` sets and added them to the derivation. Would this be okay?
