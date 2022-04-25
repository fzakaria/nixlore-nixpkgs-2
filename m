From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Mon, 25 Apr 2022 15:37:11 +0000
Message-ID: <169579.c1108733586@nixpkgs.nixlore.dev>
In-Reply-To: <169579@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#issuecomment-1108733586
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorrf for the trouble. I just realize that the LLVM package is built against the official source tarballs of each release.

Should we make a patch for that source tarball, and rewrite one every time the llvm_9 is updated?

I believe there is an one-off approach to patch it with awk, but my knowledge toward awk is very limited.
