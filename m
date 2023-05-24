From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm.llvm: build on big-parallel
Date: Wed, 24 May 2023 19:22:29 +0000
Message-ID: <232279.c1561806899@nixpkgs.nixlore.dev>
In-Reply-To: <232279@nixpkgs.nixlore.dev>
References: <232279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232279#issuecomment-1561806899
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the latest hydra builds it seems like this dropped the build time from ~2hrs to ~10-20mins:

https://hydra.nixos.org/job/nixpkgs/trunk/llvmPackages_rocm.llvm.x86_64-linux/all
