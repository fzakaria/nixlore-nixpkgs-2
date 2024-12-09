From: "lindasdon" <lindasdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.expect: configure: error: Expect can't be cross compiled
Date: Mon, 09 Dec 2024 16:38:43 +0000
Message-ID: <114983.c2528637703@nixpkgs.nixlore.dev>
In-Reply-To: <114983@nixpkgs.nixlore.dev>
References: <114983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114983#issuecomment-2528637703
X-GitHub-Login: lindasdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not cross-compiling I am building LFS on aarch64 system. Expect complained it needed build-type so I tried arm-linux-gnueabihf and it accepted and built. I built dejagnu successfully (both pkgs passed their test suites) and I am going to test by running binutils test suite which won't run without these pkgs. I think it wiil work
