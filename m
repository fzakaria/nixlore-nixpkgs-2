From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped, gcc, gdb: force targetPrefix if cross compiling
Date: Fri, 16 Apr 2021 22:03:46 +0000
Message-ID: <119625.c821587076@nixpkgs.nixlore.dev>
In-Reply-To: <119625@nixpkgs.nixlore.dev>
References: <119625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119625#issuecomment-821587076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! I've also checked: All `gcc` versions in `pkgs` build, stuff in `pkgsCross.musl64` compiles including `gdb` and also `pkgsCross.aarch64-multiplatform.buildPackages.gdb` :)
