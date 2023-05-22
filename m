From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 8.0.1 -> 9.0.0
Date: Mon, 22 May 2023 18:01:58 +0000
Message-ID: <233443.r1437170600@nixpkgs.nixlore.dev>
In-Reply-To: <233443@nixpkgs.nixlore.dev>
References: <233443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233443#pullrequestreview-1437170600
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to bring `Security` in, so that it builds on darwin:

```
       >   = note: ld: framework not found Security
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `wasmtime-cli` due to previous error
       For full logs, run 'nix-store -l /nix/store/qk2xy9s4gnby81r3a7751d8xrxqz2b6j-wasmtime-9.0.0.drv'
```
