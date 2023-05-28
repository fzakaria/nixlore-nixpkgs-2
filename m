From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Sun, 28 May 2023 10:26:46 +0000
Message-ID: <233506.r1448163169@nixpkgs.nixlore.dev>
In-Reply-To: <233506@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#pullrequestreview-1448163169
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is really only supported on 32-bit x86, right?  The `gcc_multi` thing is a bit of a hack.  So probably it would make more sense to only support 32-bit in the package, but tell 64-bit Linux to use the 32-bit version?

(But I'm not a multilib expert, so I'm happy to be corrected by somebody who knows more about how we usually handle this stuff — I just note that we don't have any other packages directly using gcc_multi apart from LLVM, but a few packages that use pkgsi686Linux.callPackage.)
