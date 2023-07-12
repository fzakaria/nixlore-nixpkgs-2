From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Wed, 12 Jul 2023 22:11:02 +0000
Message-ID: <165836.c1633274943@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1633274943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH, I wouldn't be surprised if the difference came from `linux-gnu` being interpreted as GNU but Linux, or Linux + glibc :D.

I suspect so as well, and believe this was a very unhelpful decision by `gnu-config`.

However I also think it is not particularly helpful to present this as a "GCC vs LLVM" war, especially since LLVM does not have a taxonomy for use by non-LLVM projects... it simply has "whatever the latest LLVM does".  Unless LLVM volunteers to take the burden of maintaining a stable external taxonomy it's an apples-and-oranges comparison.
