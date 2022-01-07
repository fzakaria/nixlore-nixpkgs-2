From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Fri, 07 Jan 2022 17:42:15 +0000
Message-ID: <152321.c1007601660@nixpkgs.nixlore.dev>
In-Reply-To: <152321@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#issuecomment-1007601660
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so we'll go ahead like this? Small note: `llvm12` is not an actual attribute, commit message would need to be `llvm_12` or `llvmPackages_12.llvm`.

I presume you want a backport for this?
