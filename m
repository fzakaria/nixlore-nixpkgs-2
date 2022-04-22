From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Fri, 22 Apr 2022 03:31:32 +0000
Message-ID: <169579.c1105967911@nixpkgs.nixlore.dev>
In-Reply-To: <169579@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#issuecomment-1105967911
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May have to patch llvm with [root-project/root@a9c961c](https://github.com/root-project/root/commit/a9c961cf4613ff1f0ea50f188e4a4b0eb749b17d)

@veprbl Should the patch goes directly to the `llvm_9` package in Nixpkgs, or should we customize that LLVM to inject into the 'buildInputs' here?
