From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant: 1.5.0 -> 1.5.1
Date: Wed, 13 Sep 2023 01:19:23 +0000
Message-ID: <254795.c1716792766@nixpkgs.nixlore.dev>
In-Reply-To: <254795@nixpkgs.nixlore.dev>
References: <254795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254795#issuecomment-1716792766
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to have been broken for a while on x86_64-darwin.
```
process didn't exit successfully: `/private/tmp/nix-build-qdrant-1.5.1.drv-0/source/target/x86_64-apple-darwin/release/deps/qdrant-7fd6838b9473fbef --test-threads=2` (signal: 4, SIGILL: illegal instruction)
```
https://hydra.nixos.org/build/234716628
