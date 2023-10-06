From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 06 Oct 2023 20:30:11 +0000
Message-ID: <258614.c1751369920@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1751369920
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I'll edit this post with things I've attempted to test for the static builds]
- [x] x86_64-linux: Builds: `nixpkgs/(staging + PR258614)#pkgsStatic.llvmPackages_17.clang.cc`.
- [x] x86_64-linux: Builds: `nixpkgs/(staging + PR258614)#pkgsStatic.pkgsLLVM.llvmPackages_17.clang.cc` with an overlay to set `llvmPackages = llvmPackages_17`.
- [x] x86_64-linux: Builds: As above (`pkgsStatic`, `pkgsStatic.pkgsLLVM`) but also with `llvmPackages_git`.
