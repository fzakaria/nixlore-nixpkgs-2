From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: 1.14.2 -> 1.14.3
Date: Thu, 06 May 2021 18:30:26 +0000
Message-ID: <121941.c833760729@nixpkgs.nixlore.dev>
In-Reply-To: <121941@nixpkgs.nixlore.dev>
References: <121941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121941#issuecomment-833760729
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121941` at 78ba154e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- dogecoin

  1 package built successfully:

- dogecoind

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/dogecoin.nix:20:3:
```
   |
20 |   buildInputs = [ openssl db5 openssl util-linux
   |   ^
```
--------

Result of `nixpkgs-review pr 121941` at 78ba154e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- dogecoin

  1 package built successfully:

- dogecoind
