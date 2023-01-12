From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add enableCopyLibGccHack
Date: Thu, 12 Jan 2023 02:13:06 +0000
Message-ID: <210112.c1379724201@nixpkgs.nixlore.dev>
In-Reply-To: <210112@nixpkgs.nixlore.dev>
References: <210112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210112#issuecomment-1379724201
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> guix have their gcc patched so it will add libgcc to all libraries they build btw: https://github.com/guix-mirror/guix/blob/5e4ec8218142eee8e6e148e787381a5ef891c5b1/gnu/packages/gcc.scm#L243

@Mic92, thank you **so much** for this link.

The most important part of that link is that it links to [this mailing list posting](https://sourceware.org/legacy-ml/libc-help/2013-11/msg00026.html).  That was incredibly helpful.

I bet that explains why all previous attempts to pull `libgcc_s` from anywhere other than the exact same directory that contains `glibc` had failed.  It also explains how to make them not fail.
