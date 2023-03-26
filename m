From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Sun, 26 Mar 2023 16:39:48 +0000
Message-ID: <213202.c1484152944@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1484152944
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an upstream issue on those missing intrinsics? We can keep LLVM14 for them I guess.

I'm not sure the intrinsics are actually missing from LLVM15 or anything (still appear to be there in source, etc). I don't have a good understanding of how the swift build process works (the error messages actually do reference clang-14 but it's not obvious to me how/where that's coming from) and I've been dragging my feet on digging deeper.

I'll take another look tonight though.
