From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-adwaita build stuck
Date: Mon, 16 Jun 2025 18:41:44 +0000
Message-ID: <164686.c2977683178@nixpkgs.nixlore.dev>
In-Reply-To: <164686@nixpkgs.nixlore.dev>
References: <164686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164686#issuecomment-2977683178
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a fully cached build on current master. 

```
$ git rev-parse HEAD
b4286452f20ef8fe7ead614963f08ad79305fc1b

$ nix-build -A haskellPackages.gi-adwaita -j 0
these 13 paths will be fetched (76.66 MiB download, 1250.21 MiB unpacked):
  /nix/store/l24h64bbz9k0ag0ffjs1b8v4j8gz1bp8-appstream-1.0.4-dev
  /nix/store/mcchrvwdgsjx1cxcfc8jdkfalr13ys32-gi-adwaita-1.0.8
  /nix/store/376wmmmzdal66q1ji0c704h71w6i43mr-gi-adwaita-1.0.8-doc
  /nix/store/7q3nlkqq49p12drshhqv9kmcqd9cgmbn-gi-gdk4-4.0.10
  /nix/store/i5bd0185wkr6h0ab1rak2l494fxf7g6a-gi-gdk4-4.0.10-doc
  /nix/store/qwz2lrpg9nsz4lb1868sif7yim110zls-gi-graphene-1.0.8
  /nix/store/iaakqgv0g3mqny4xiaf3a0dpsvch5p8h-gi-graphene-1.0.8-doc
  /nix/store/d19xyqbqs71l6jdczs3ldslnpg40rf2z-gi-gsk-4.0.9
  /nix/store/50y41i3f6a6qhssvxm19vhd3ipscbwy3-gi-gsk-4.0.9-doc
  /nix/store/7w07aplzmci7ig5wk2933wcjhd2lpv3q-gi-gtk4-4.0.12
  /nix/store/z8x46nb3kciq7d6gfsamyxp5z2rkzf3h-gi-gtk4-4.0.12-doc
  /nix/store/3fqd3024jdy5xmgnzgw2phbnfffkmh48-gtk4-4.18.5-dev
  /nix/store/9qnzfi8vwv7i3ksc8sx08l4hvskspff0-libadwaita-1.7.2-dev
copying path '/nix/store/l24h64bbz9k0ag0ffjs1b8v4j8gz1bp8-appstream-1.0.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/iaakqgv0g3mqny4xiaf3a0dpsvch5p8h-gi-graphene-1.0.8-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/i5bd0185wkr6h0ab1rak2l494fxf7g6a-gi-gdk4-4.0.10-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/3fqd3024jdy5xmgnzgw2phbnfffkmh48-gtk4-4.18.5-dev' from 'https://cache.iog.io'...
copying path '/nix/store/qwz2lrpg9nsz4lb1868sif7yim110zls-gi-graphene-1.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/50y41i3f6a6qhssvxm19vhd3ipscbwy3-gi-gsk-4.0.9-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/z8x46nb3kciq7d6gfsamyxp5z2rkzf3h-gi-gtk4-4.0.12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7q3nlkqq49p12drshhqv9kmcqd9cgmbn-gi-gdk4-4.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/9qnzfi8vwv7i3ksc8sx08l4hvskspff0-libadwaita-1.7.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d19xyqbqs71l6jdczs3ldslnpg40rf2z-gi-gsk-4.0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/376wmmmzdal66q1ji0c704h71w6i43mr-gi-adwaita-1.0.8-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7w07aplzmci7ig5wk2933wcjhd2lpv3q-gi-gtk4-4.0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/mcchrvwdgsjx1cxcfc8jdkfalr13ys32-gi-adwaita-1.0.8' from 'https://cache.nixos.org'...
/nix/store/mcchrvwdgsjx1cxcfc8jdkfalr13ys32-gi-adwaita-1.0.8
```

Also builds on current `haskell-updates` so closing
