From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxtools: 2.2.1 -> unstable-2021-12-23; tntnet: 2.2.1 -> unstable-2021-03-29
Date: Mon, 16 May 2022 02:32:11 +0000
Message-ID: <172976.c1127151794@nixpkgs.nixlore.dev>
In-Reply-To: <172976@nixpkgs.nixlore.dev>
References: <172976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172976#issuecomment-1127151794
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failure might have something to do with the differing gcc versions

```
nix-repl> legacyPackages.aarch64-linux.gcc
«derivation /nix/store/f3bmmfa0yjdwbcg26d5g6j0pcw6rb0dw-gcc-wrapper-9.3.0.drv»

nix-repl> legacyPackages.x86_64-linux.gcc
«derivation /nix/store/3f5j2vnm9rw8j4vdnmgp69za10k697zc-gcc-wrapper-11.3.0.drv»
```
