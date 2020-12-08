From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_10: cross-compilation support
Date: Tue, 08 Dec 2020 04:34:34 +0000
Message-ID: <100574.r546738565@nixpkgs.nixlore.dev>
In-Reply-To: <100574@nixpkgs.nixlore.dev>
References: <100574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100574#pullrequestreview-546738565
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

useLLVM support still works:

$ nix build github:thefloweringash/nixpkgs\?ref=clang-10-cross-compile#pkgsCross.wasi32.hello

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
