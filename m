From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 20:39:22 +0000
Message-ID: <132597.c892958650@nixpkgs.nixlore.dev>
In-Reply-To: <132597@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#issuecomment-892958650
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to cross to riscv64 by `nix build -f . pkgsCross.riscv64.boost175` while it can be built without this PR.
[Build log](https://gist.github.com/oxalica/0f35d9619d2aad5f46f9b851c2a16f7e)
The log shows it is built successfully but unexpectedly fail just before installing.
