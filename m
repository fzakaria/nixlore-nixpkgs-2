From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: bootstrap riscv64 (Step 2)
Date: Tue, 30 Nov 2021 09:07:48 +0000
Message-ID: <147942.c982428338@nixpkgs.nixlore.dev>
In-Reply-To: <147942@nixpkgs.nixlore.dev>
References: <147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147942#issuecomment-982428338
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't tested, but I think the -fopenmp problem described here still exists.

It should be fixed now.

For test: `nix shell -f . gcc --argstr system riscv64-linux --command gcc -fopenmp test.c` (requires binfmt)
The built `gcc` is also available in https://riscv64.cachix.org, or you can build it yourself.
