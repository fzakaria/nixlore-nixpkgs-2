From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.1.0 -> 2.2.0
Date: Mon, 22 Jun 2020 10:04:27 +0000
Message-ID: <91275.r434780803@nixpkgs.nixlore.dev>
In-Reply-To: <91275@nixpkgs.nixlore.dev>
References: <91275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91275#pullrequestreview-434780803
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails for me with the following error:

```
hash mismatch in fixed-output derivation '/nix/store/70364i54rpmylw1rgayrc6ibh27ysp8g-49e71d252f54871a6bc49cb1cba103d385a543b8.patch':
  wanted: sha256:12dh3mkwvpg57m2hsf7nnnjy4852m38x45p13dcw9i2si8qbczqp
  got:    sha256:13b2faf50gimj7f17dlx4gmd8ph8ipgihpzfqbvmfjlbf1v95fsj
cannot build derivation '/nix/store/ganw841lbxzr3wsx4b071a7jw8jhdmda-httpie-2.2.0.drv': 1 dependencies couldn't be built
[0 built (1 failed), 23 copied (7.0 MiB), 1.4 MiB DL]
error: build of '/nix/store/ganw841lbxzr3wsx4b071a7jw8jhdmda-httpie-2.2.0.drv' failed
```

Please note that the hashes from `nix-prefetch-url` are not equivalent to the hashes for `fetchpatch`.
