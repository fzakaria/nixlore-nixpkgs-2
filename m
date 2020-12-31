From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] llvmPackages_8.llvm: fix build with gcc 10
Date: Thu, 31 Dec 2020 03:34:46 +0000
Message-ID: <108017.c752831716@nixpkgs.nixlore.dev>
In-Reply-To: <108017@nixpkgs.nixlore.dev>
References: <108017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108017#issuecomment-752831716
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @r-burns! It looks like the patch is based on a change submitted upstream: https://reviews.llvm.org/file/data/tvo2b5dbskz6ybaz2zcn/PHID-FILE-lrja2af5rozq3grqej5g/file, but the upstream patch contains the whole context of the file, which is probably unnecessary.

I'm just waiting for the build to finish to verify the fix.
