From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of gfortran failed for riscv64
Date: Wed, 10 May 2023 12:37:54 +0000
Message-ID: <230626.c1542137934@nixpkgs.nixlore.dev>
In-Reply-To: <230626@nixpkgs.nixlore.dev>
References: <230626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230626#issuecomment-1542137934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I don't think this ever worked, but it does now (after #231020).

Also we probably have similar problems with cross-built native compilers for all other languages except C/C++ (because stdenv sets flags for those) if their standard library is bundled with gcc.
