From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 9.6 - foundation patch doesn't compile
Date: Wed, 19 Jul 2023 19:59:38 +0000
Message-ID: <243984.c1642676536@nixpkgs.nixlore.dev>
In-Reply-To: <243984@nixpkgs.nixlore.dev>
References: <243984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243984#issuecomment-1642676536
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error:
```
error: value is a function while a set was expected

       at /nix/store/gds8ccai5palk10iaa3604z7pjmczjym-source/pkgs/development/haskell-modules/lib/compose.nix:38:28:

           37|    */
           38|   overrideCabal = f: drv: (drv.override (args: args // {
             |                            ^
           39|     mkDerivation = drv: (args.mkDerivation drv).override f;
(use '--show-trace' to show detailed location information)
```

I applied an empty arg cause it said its a function
