From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_git.libcxx: LLVM15 changes and libcxxrt on FreeBSD
Date: Wed, 05 Apr 2023 15:33:06 +0000
Message-ID: <223255.r1373183620@nixpkgs.nixlore.dev>
In-Reply-To: <223255@nixpkgs.nixlore.dev>
References: <223255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223255#pullrequestreview-1373183620
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good!

The `preInstall` on `libcxx` indeed isn't needed anymore; IIRC switching to using the the clang built alongside `libcxx` removed the need to patch out the "other" libcxxabi dylib.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
