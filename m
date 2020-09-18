From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: riscv-gnu-toolchain
Date: Fri, 18 Sep 2020 19:34:17 +0000
Message-ID: <98220.c695048652@nixpkgs.nixlore.dev>
In-Reply-To: <98220@nixpkgs.nixlore.dev>
References: <98220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98220#issuecomment-695048652
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly are you looking for? nixpkgs does have support for cross-compiling to riscv, e.g. you can just build gnu hello with `nix-build -A pkgsCross.riscv64.hello` in a nixpkgs checkout.
