From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_14: Fix build on aarch64-linux
Date: Mon, 12 Dec 2022 16:16:29 +0000
Message-ID: <201485.c1346815914@nixpkgs.nixlore.dev>
In-Reply-To: <201485@nixpkgs.nixlore.dev>
References: <201485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201485#issuecomment-1346815914
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected a broken `llvm_14` on aarch64-linux to 74965741696bf79fd67501a55b1b60683c2b5d62.

In https://hydra.nixos.org/build/201827173 it fails >80 tests.
