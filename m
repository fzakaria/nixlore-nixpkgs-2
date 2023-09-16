From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Sat, 16 Sep 2023 08:36:51 +0000
Message-ID: <214524.c1722177756@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1722177756
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@natto1784 Yes, file a new issue. Please also provide reproducibility bits, including the error message you see, the package expression you're trying to build, and the nixpkgs revision. I'm guessing the issue you're seeing is `pkgsStatic.llvmPackages_16.libcxxabi` failing to build, which is a different problem specific to static builds.
