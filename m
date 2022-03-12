From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llvmPackages_14.openmp: unbreak
Date: Sat, 12 Mar 2022 17:39:18 +0000
Message-ID: <163868.c1065927581@nixpkgs.nixlore.dev>
In-Reply-To: <163868@nixpkgs.nixlore.dev>
References: <163868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163868#issuecomment-1065927581
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like others need fixing too, see #162423 .  Especially `libunwind` and `libcxxabi`.  `libunwind` is trickier re:patch.
@Ericson2314 IIRC you upstreamed some patches to LLVM re:GNUInstallDirs, what's the status there? And don't suppose you have patches for these already or would be willing to take a look? Thanks!
