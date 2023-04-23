From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: set LLVM
Date: Sun, 23 Apr 2023 08:48:27 +0000
Message-ID: <227424.c1518997775@nixpkgs.nixlore.dev>
In-Reply-To: <227424@nixpkgs.nixlore.dev>
References: <227424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227424#issuecomment-1518997775
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Sun, 23 Apr 2023, maralorn wrote:

> We currently use llvm 12, and I don’t expect that to change before branch-off.

Then llvm-ffi must be built with Cabal flag "llvm1200" enabled.
