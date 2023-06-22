From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas3: fix cross
Date: Thu, 22 Jun 2023 10:03:23 +0000
Message-ID: <239160.r1492845979@nixpkgs.nixlore.dev>
In-Reply-To: <239160@nixpkgs.nixlore.dev>
References: <239160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239160#pullrequestreview-1492845979
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
nix-repl> pkgsCross.aarch64-multiplatform.goocanvas3.nativeBuildInputs
[ «derivation /nix/store/5jjgpw6pz9wwlhgqpv17d705s9g03r6v-aarch64-unknown-linux-gnu-pkg-config-wrapper-0.29.2.drv» «derivation /nix/store/zrm5l0g4lj55bdqvjj4jj8cfnrnrd2jg-gettext-0.21.1.drv» «derivation /nix/store/jkpjppndrz4blshcb6vx1fjr9621gyhl-gobject-introspection-wrapped-1.76.1.drv» «derivation /nix/store/92k5kd846q6njkjb8wgdvicpcdjdxxpb-gtk-doc-1.33.2.drv» «derivation /nix/store/yiz02npf6gzdskz9bbb264q4hi2j7fqv-python3-3.10.12.drv» ]
```

cross works without this change
