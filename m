From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.gccForLibs: use recent gcc
Date: Mon, 07 Mar 2022 17:32:32 +0000
Message-ID: <163044.c1060943744@nixpkgs.nixlore.dev>
In-Reply-To: <163044@nixpkgs.nixlore.dev>
References: <163044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163044#issuecomment-1060943744
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested the PR when cross compiling LLVM from x86-64 to x86. The current version pulls in `gcc 6.5.0` which fails to build, the PR solves the issue.

It would also close #146865
