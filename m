From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 0.21.0 -> 0.21.1
Date: Sat, 01 May 2021 21:12:42 +0000
Message-ID: <121432.c830695280@nixpkgs.nixlore.dev>
In-Reply-To: <121432@nixpkgs.nixlore.dev>
References: <121432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121432#issuecomment-830695280
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121432` at a4cd2553 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- bitcoind

  1 package built successfully:

- bitcoin

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/bitcoin.nix:48:3:
```
   |
48 |   buildInputs = [ boost zlib zeromq miniupnpc libevent ]
   |   ^
```
--------

Result of `nixpkgs-review pr 121432` at a4cd2553 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- bitcoin

  1 package built successfully:

- bitcoind
