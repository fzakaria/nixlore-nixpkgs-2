From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: remove hardcoded hash of 21.11's `x86_64-linux.stdenv`
Date: Wed, 27 Jul 2022 18:10:58 +0000
Message-ID: <171223.c1197122139@nixpkgs.nixlore.dev>
In-Reply-To: <171223@nixpkgs.nixlore.dev>
References: <171223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171223#issuecomment-1197122139
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce the issue I recommend simply
```
nix-build -QA coreboot-toolchain.x64.src --check
```
