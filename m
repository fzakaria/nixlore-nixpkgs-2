From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.compiler-rt missing many libs on i686
Date: Tue, 14 Nov 2023 16:13:42 +0000
Message-ID: <97688.c1810582529@nixpkgs.nixlore.dev>
In-Reply-To: <97688@nixpkgs.nixlore.dev>
References: <97688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97688#issuecomment-1810582529
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is because of the `compiler-rt-libc`/`compiler-rt-no-libc` distinction, which exists if `useLLVM` is set.

I tested on a different target (`x86_64-unknown-linux-gnu`) and the behavior is the same.
