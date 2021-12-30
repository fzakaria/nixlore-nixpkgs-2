From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Thu, 30 Dec 2021 19:56:16 +0000
Message-ID: <152667.c1003162874@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1003162874
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On linux, the most trouble it causes is if something is reading the output of the program and it chokes on the unexpected warning/error, and I'm eyeing up the patch @ https://sourceware.org/bugzilla/show_bug.cgi?id=20172 to possibly work around that.

LD_PRELOAD warnings aren't the only problem on Linux, and there's also argv[0]. I have #143060 to address both.
