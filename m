From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.3.13 -> 1.4.0
Date: Mon, 05 Oct 2020 07:58:44 +0000
Message-ID: <99612.c703468783@nixpkgs.nixlore.dev>
In-Reply-To: <99612@nixpkgs.nixlore.dev>
References: <99612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99612#issuecomment-703468783
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99612` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- sbt (simpleBuildTool)
- sbt-with-scala-native
```
hash mismatch in fixed-output derivation '/nix/store/ykmn1718xpjzii93cdbvb0liydvv545p-sbt-1.4.0.tgz':
  wanted: sha256:1ldjc05hl121qjy4qs089jywk8ms135h5w9iv8nlcmlrzzgicpas
  got:    sha256:1mgfs732w1c1p7dna7h47x8h073lvjs224fqlpkkvq10153mnxxl
cannot build derivation '/nix/store/d8sswlsinsqd6b1wq2lp165frnhfy3lk-sbt-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v2vbxny74izviq3mgj7czdm277vdiqy8-sbt-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cq221ggfk6hmg0fkm91nrrfyxf1vzadr-env.drv': 2 dependencies couldn't be built
```
That is probably because the piccolo.link service is broken (for me it returned 500 internal server errors constantly last week).
