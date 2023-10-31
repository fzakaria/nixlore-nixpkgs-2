From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.clang: bind linker on compiling clang
Date: Tue, 31 Oct 2023 17:13:52 +0000
Message-ID: <220595.c1787642277@nixpkgs.nixlore.dev>
In-Reply-To: <220595@nixpkgs.nixlore.dev>
References: <220595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220595#issuecomment-1787642277
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce the error locally:

```
nix eval .#legacyPackages.aarch64-darwin.nixStatic --show-trace
```
