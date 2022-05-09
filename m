From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootQemuRiscv64Smode: Fix build with binutils 2.38
Date: Mon, 09 May 2022 01:47:34 +0000
Message-ID: <172049.c1120548194@nixpkgs.nixlore.dev>
In-Reply-To: <172049@nixpkgs.nixlore.dev>
References: <172049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172049#issuecomment-1120548194
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's strange. This should not be required as we have bumped gcc to 11 for riscv. Would you please try building again without the patch.

I just tried building `pkgsCross.riscv64.ubootQemuRiscv64Smode` on master and encountered the same error. GCC 11 is required to understand the extensions, but you still need the patch to enable them in march.
