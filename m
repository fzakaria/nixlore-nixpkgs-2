From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: gldriverquery segfaults
Date: Fri, 04 Aug 2023 09:51:40 +0000
Message-ID: <234839.c1665342841@nixpkgs.nixlore.dev>
In-Reply-To: <234839@nixpkgs.nixlore.dev>
References: <234839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234839#issuecomment-1665342841
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think that we should try rebuilding Mesa with LLVM 16. On a Nobara 37 install with LLVM 15 i had earlier, i also saw this issue. While currently i tested Steam on Fedora 38 which uses LLVM 16.0.6, i no longer see the gldriverquery crash in dmesg.
