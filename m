From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Mon, 05 Sep 2022 06:31:03 +0000
Message-ID: <137877.c1236587482@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1236587482
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, I've managed to build `pkgsCross.aarch64-multiplatform.gcc` upgrading it to version 12.1.0 (already present in nixpkgs, but default `gcc` for aarch64-darwin is 11.2.0). I will try to check if binaries produced by this compiler is workable and after that I think we can try to find since which version of gcc it begin to build.
