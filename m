From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Thu, 18 Aug 2022 06:06:29 +0000
Message-ID: <187068.c1219074469@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#issuecomment-1219074469
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds just fine using `nix-shell --pure` and https://review.coreboot.org/c/coreboot/+/66835
> 
> I applied the first two of your patches locally on nixpkgs master. The [build.log](https://github.com/NixOS/nixpkgs/files/9364545/build.log). Not sure what is wrong here.

From looking at [other people](https://github.com/ghdl/ghdl/pull/2057/commits/8c5689b93e68ac34cdf7dd089a3990ae22f0049c), it seems this is actually something to be fixed. But I'm still not sure this causes the build failure...
