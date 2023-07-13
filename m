From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: disable glibc<->libgcc circularity workaround for windows and LLVM
Date: Thu, 13 Jul 2023 18:34:49 +0000
Message-ID: <243249.c1634714651@nixpkgs.nixlore.dev>
In-Reply-To: <243249@nixpkgs.nixlore.dev>
References: <243249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243249#issuecomment-1634714651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsLLVM.stdenv` still fails, with

Latest push should fix that.

@ofborg build pkgsLLVM.stdenv
