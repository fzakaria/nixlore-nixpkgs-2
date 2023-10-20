From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 20 Oct 2023 14:08:11 +0000
Message-ID: <258614.c1772808388@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1772808388
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius and other LLVM maintainers @dtzWill @Ericson2314 @lovek323 @primeos @alyssais @rrbutani @sternenseemann.

Can I suggest this gets merged in its current state?

Since nothing will depend on it initially, it strictly adds to the ecosystem. If there are underlying new issues which need to be discovered and fixed out, it will be easier for users (who want to) to discover and report those issues by experimenting with llvmPackages_17 if it is in nixpkgs. I appreciate that ideally lldb would get fixed first, it could get marked as known broken; I also think it could be fixed fairly quickly as well and don't see why it can't happen post-merge. Any thoughts? If there are known reasons to hold this back, besides lldb, please speak up. So far as I am aware currently it doesn't introduce any new divergence with llvmPackages_git for example, and it does generally improve things.
