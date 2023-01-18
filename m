From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Wed, 18 Jan 2023 22:19:35 +0000
Message-ID: <195606.c1396168798@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1396168798
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86 darwin: Crystal itself looks like it's out of the woods! Nice!

Result of `nixpkgs-review pr 195606` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- ameba
- crystal2nix
- mint
- oq
- thicket

  8 packages built:

- crystal (crystal_1_7)
- crystal_1_2
- icr
- invidious
- kakoune-cr
- lucky-cli
- scry
- shards (shards_0_17)
