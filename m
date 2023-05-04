From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Thu, 04 May 2023 17:46:11 +0000
Message-ID: <213202.c1535170481@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1535170481
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming #229852 goes through I'll update this PR to bump the now pinned LLVM version in all the packages that successfully built with `llvmPackages_latest = llvmPackages_15`.

There are also a few extant changes to the LLVM package sets on this branch that we do actually want (and that should be applied to LLVM 16).
