From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mandoc: 1.14.5 -> 1.14.6
Date: Thu, 23 Sep 2021 19:09:06 +0000
Message-ID: <138560.c926080865@nixpkgs.nixlore.dev>
In-Reply-To: <138560@nixpkgs.nixlore.dev>
References: <138560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138560#issuecomment-926080865
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested these changes in the following way:

* Been using the mandoc release candidate via the NixOS module added as my exclusive man viewer since Sunday
* Tested various mandoc scripts I have relying on `-T html` and `-T lint`
* Tested compilation on `x86_64-linux` and `x86_64-darwin`
* Tested compilation of `{pkgsLLVM,pkgsStatic,pkgsMusl}.mandoc` on `x86_64-linux`
* Tested cross-compilation of all packages in `pkgsCross.x86_64-netbsd.netbsd`, no new regressions
