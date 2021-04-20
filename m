From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.llvmPackages.libcxxStdenv does not produce static c++ binaries
Date: Tue, 20 Apr 2021 16:03:00 +0000
Message-ID: <111010.c823402679@nixpkgs.nixlore.dev>
In-Reply-To: <111010@nixpkgs.nixlore.dev>
References: <111010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111010#issuecomment-823402679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.libcxxStdenv` (as opposed to `pkgsStatic.llvmPackages.libcxxStdenv` should work). Unfortunately the static adapters don't get applied to all llvm stdenvs atm.

#118313 should fix this for the most obvious cases (can you check your reproducer against that PR?).
