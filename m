From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang_15: add nostdlibinc flag
Date: Thu, 23 Feb 2023 15:05:13 +0000
Message-ID: <217825.rc1115825358@nixpkgs.nixlore.dev>
In-Reply-To: <217825.rc1115800932@nixpkgs.nixlore.dev>
References: <217825@nixpkgs.nixlore.dev> <217825.rc1115800932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217825#discussion_r1115825358
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/13/clang/add-nostdlibinc-flag.patch b/pkgs/development/compilers/llvm/13/clang/add-nostdlibinc-flag.patch
> @@ -1,18 +0,0 @@
> -diff --git a/lib/Driver/Driver.cpp b/lib/Driver/Driver.cpp

I think this is adequately covered by my commit message, which I made quite thorough for exactly this reason.  IMO it's more useful to have a commit that you can checkout and be guaranteed to reproduce to understand the failure, than a comment that might go out of date.
