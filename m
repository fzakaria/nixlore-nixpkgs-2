From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: fix cross compilation to x86_64
Date: Mon, 06 Nov 2023 00:51:20 +0000
Message-ID: <233628.r1714116488@nixpkgs.nixlore.dev>
In-Reply-To: <233628@nixpkgs.nixlore.dev>
References: <233628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233628#pullrequestreview-1714116488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Rust changes look great.

Built:

- [x] `tests.cross.sanity`
- :skull_and_crossbones: `pkgsCross.gnu64_simplekernel.mesa-23.1.9`
  - Needs https://github.com/NixOS/nixpkgs/pull/265891
  - Needs https://github.com/NixOS/nixpkgs/pull/265162
  - Probably needs https://github.com/NixOS/nixpkgs/pull/240435

Reviewed-by: ghost <ghost@users.noreply.github.com>
