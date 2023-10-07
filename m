From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Sat, 07 Oct 2023 10:25:48 +0000
Message-ID: <259039.c1751675401@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1751675401
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an otherwise-abandoned branch of mine I made bintools-wrapper add `-no-dynamic-linker` when its detected `linkType` was not `dynamic` to prevent similar problems with LLVM-built static binaries (fixed by other means now):

https://github.com/risicle/nixpkgs/commit/44555fbb71623e5e6c34338f571a12f7129d18c4
