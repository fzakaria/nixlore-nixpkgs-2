From: "JonathanLorimer" <JonathanLorimer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc 9.6 - foundation patch doesn't compile
Date: Wed, 19 Jul 2023 19:56:01 +0000
Message-ID: <243984.c1642672261@nixpkgs.nixlore.dev>
In-Reply-To: <243984@nixpkgs.nixlore.dev>
References: <243984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243984#issuecomment-1642672261
X-GitHub-Login: JonathanLorimer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MangoIV How do you override patches and set them `[]` I am only seeing `appendPatch` in the regular functions, and this is not working for me:
```nix
          foundation = overrideCabal (drv: { patches = []; }) (hprev.foundation {});
```
