From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Initial support for OpenRISC 1000
Date: Sat, 18 Jul 2020 22:38:17 +0000
Message-ID: <93368.c660552403@nixpkgs.nixlore.dev>
In-Reply-To: <93368@nixpkgs.nixlore.dev>
References: <93368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93368#issuecomment-660552403
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we may need a newer version of `binutils` to build this toolchain:

https://github.com/bminor/binutils-gdb/blob/binutils-2_31-branch/cpu/or1k.opc -> no ha() implemented
https://github.com/bminor/binutils-gdb/blob/binutils-2_32-branch/cpu/or1k.opc -> ha() implemented at line 290

Currently `binutils` is 2.31.1 in `nixpkgs`; I suppose it should build on https://github.com/NixOS/nixpkgs/pull/89793.
