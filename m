From: "tgharib" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bukut: init at 0.11
Date: Fri, 21 Jan 2022 19:58:58 +0000
Message-ID: <155783.c1018817481@nixpkgs.nixlore.dev>
In-Reply-To: <155783@nixpkgs.nixlore.dev>
References: <155783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155783#issuecomment-1018817481
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like I forgot to update the sha256 checksum when I switched to using the tag.

```
building the system configuration...
error: hash mismatch in fixed-output derivation '/nix/store/qnd0zpcfxjil84wxr2d9nfg3c9663ixd-source.drv':
         specified: sha256-MCAyMvzXnC7QSpWeG7qorK4JmRBMzG3eGsp5YpKmVjg=
            got:    sha256-Hp9/tSdRNAoll/fYNJuhYC7cgy5AK3PUtYUsS6zsz1Y=
error: 1 dependencies of derivation '/nix/store/m2p00akk0r3j8pi5iw70m7nx7m1mwvvn-bukut-0.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zr3kak90psjwyz2n1ckq6lhx6s42xqgd-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vxyfd26j19lddk9n6dhwky5hla5rpw6b-nixos-system-Taha-Desktop-Linux-21.11.20220121.de287ab.drv' failed to build
```

What is the correct way to proceed? Start a new PR?

@legendofmiracles
