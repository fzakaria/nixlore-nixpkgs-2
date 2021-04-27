From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-unlimited: 1.9.0.1 -> 1.9.1.1
Date: Tue, 27 Apr 2021 17:10:43 +0000
Message-ID: <120880.c827770125@nixpkgs.nixlore.dev>
In-Reply-To: <120880@nixpkgs.nixlore.dev>
References: <120880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120880#issuecomment-827770125
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120880` at e9cb66f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- bitcoind-unlimited

  1 package built successfully:

- bitcoin-unlimited

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/bitcoin-unlimited.nix:21:3:
```
   |
21 |   buildInputs = [ openssl db48 boost zlib
   |   ^
```
--------

Result of `nixpkgs-review pr 120880` at e9cb66f9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- bitcoind-unlimited

  1 package built successfully:

- bitcoin-unlimited
