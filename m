From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxHook: Fix cross compilation
Date: Sat, 09 Sep 2023 18:07:00 +0000
Message-ID: <249157.r1618678964@nixpkgs.nixlore.dev>
In-Reply-To: <249157@nixpkgs.nixlore.dev>
References: <249157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249157#pullrequestreview-1618678964
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry I forgot that my pr only fixed splicing `python3Packages.callPackage { python }:` while the hook splicing within the set (used by callPackage) is still broken and will eventually be fixed by https://github.com/NixOS/nixpkgs/pull/228139

the rebuilds are a bit weird so i'll check why that is happening

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
