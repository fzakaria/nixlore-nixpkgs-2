From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: 8.10.4 -> 8.10.6
Date: Tue, 08 Jun 2021 14:44:33 +0000
Message-ID: <126195.c856830858@nixpkgs.nixlore.dev>
In-Reply-To: <126195@nixpkgs.nixlore.dev>
References: <126195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126195#issuecomment-856830858
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the patch applied we can build `swagger2` which was [failing previously](https://hydra.nixos.org/build/144922538) due to doctest issues:

```console
$ nix-build -A haskellPackages.swagger2
/nix/store/m4f1ppcmps8d5vmvm0iznrr93idr6a88-swagger2-2.6
```
