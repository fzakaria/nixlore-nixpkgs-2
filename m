From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not install sys-include headers for cross-compilers.
Date: Sat, 11 Mar 2023 18:47:17 +0000
Message-ID: <219811.c1464980769@nixpkgs.nixlore.dev>
In-Reply-To: <219811@nixpkgs.nixlore.dev>
References: <219811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219811#issuecomment-1464980769
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightly tested a few targets from `x86_64-linux` host:
- `pkgsCross.mingw64`
- `pkgsCross.riscv64`
- `pkgsCross.mmix`
- `pkgsMusl`
- `pkgsi686Linux`
- `pkgsStatic`

All seem to work.
