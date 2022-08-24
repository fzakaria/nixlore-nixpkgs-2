From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Wed, 24 Aug 2022 21:22:17 +0000
Message-ID: <185297.c1226381339@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1226381339
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More failures:

* `init_disassemble_info()` API fallout:

  - [x] eztrace: https://github.com/NixOS/nixpkgs/pull/188224
  - [x] kcov: https://github.com/NixOS/nixpkgs/pull/188259
  - [x] bpftrace: https://github.com/NixOS/nixpkgs/pull/188261
  - [x] honggfuzz: https://github.com/NixOS/nixpkgs/pull/188262

* `PTR` -> `void *` API cleanup fallout:

  - [x] ucx: https://github.com/NixOS/nixpkgs/pull/188258
