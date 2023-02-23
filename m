From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang_15: add nostdlibinc flag
Date: Thu, 23 Feb 2023 15:15:28 +0000
Message-ID: <217825.rc1115839051@nixpkgs.nixlore.dev>
In-Reply-To: <217825.rc1115800932@nixpkgs.nixlore.dev>
References: <217825@nixpkgs.nixlore.dev> <217825.rc1115800932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217825#discussion_r1115839051
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/clang/add-nostdlibinc-flag.patch b/pkgs/development/compilers/llvm/13/clang/add-nostdlibinc-flag.patch
> @@ -1,18 +0,0 @@
> -diff --git a/lib/Driver/Driver.cpp b/lib/Driver/Driver.cpp

👍 That's fair; it took me a little while to realize why the flag was actually needed but agreed that the test case is more valuable; once you've got it, it's pretty straightforward to figure the rest out.
