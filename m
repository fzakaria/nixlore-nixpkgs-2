From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Haskell package `lsp_2_1_0_0` on `master`
Date: Sun, 17 Sep 2023 22:00:42 +0000
Message-ID: <250091.c1722578742@nixpkgs.nixlore.dev>
In-Reply-To: <250091@nixpkgs.nixlore.dev>
References: <250091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250091#issuecomment-1722578742
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This succeeds now:

```
$ nix search nixpkgs/master#haskellPackages lsp | grep 2.1.0.0    

* legacyPackages.x86_64-linux.haskellPackages.lsp (2.1.0.0)


$ nix build nixpkgs/master#haskellPackages.lsp          


```
