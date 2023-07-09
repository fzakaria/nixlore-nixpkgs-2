From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cctools-llvm: use cctools assembler on LLVM 11 and x86_64-darwin
Date: Sun, 09 Jul 2023 18:49:34 +0000
Message-ID: <242202.c1627794499@nixpkgs.nixlore.dev>
In-Reply-To: <242202@nixpkgs.nixlore.dev>
References: <242202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242202#issuecomment-1627794499
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked [the failure of `texlive-core-big.bin-2022`](https://malob.github.io/nix-review-tools-reports/nixpkgs:staging-next/nixpkgs_staging-next_1797419.html) this morning and found that `ICU_LIBS` was not correctly set. If the fix for `icu` triggers a world build on darwin, I'm thinking of retargeting this PR on staging-next.
