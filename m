From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfold: 3.0.0 -> 4.0.0
Date: Wed, 11 May 2022 10:04:49 +0000
Message-ID: <172368.c1123494293@nixpkgs.nixlore.dev>
In-Reply-To: <172368@nixpkgs.nixlore.dev>
References: <172368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172368#issuecomment-1123494293
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix shell .#nixpkgs-review --command bash -c "nixpkgs-review pr 172368"` on my Intel Darwin machine was happy, on NixOS 21.11 I get seemingly unrelated errors in the plumbing. If they are indicative of real problems I'm happy to investigate further, but a typical `nix build .#gfold` and poking at `./result/bin/gfold` has a superficially working binary.
> Stack trace

That issue is now fixed
