From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.llvmPackages_12.compiler-rt: fix build
Date: Sat, 17 Jul 2021 22:30:54 +0000
Message-ID: <130157.c881968350@nixpkgs.nixlore.dev>
In-Reply-To: <130157@nixpkgs.nixlore.dev>
References: <130157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130157#issuecomment-881968350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 130157` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.tiledb
- python39Packages.tiledb

  13 packages failed to build and are new build failures:

- ccls: log was empty
- chromium: log was empty
- clipbuzz: log was empty
- cloudcompare: log was empty
- google-cloud-cpp: log was empty
- pdal: log was empty
- puppeteer-cli: log was empty
- river: log was empty
- tiledb: log was empty
- ungoogled-chromium: log was empty
- vscode-extensions.ms-vscode.cpptools: log was empty
- zig: log was empty
- zls: log was empty

11 packages built:

- bat-extras.prettybat
- clang-analyzer
- clang-tools
- clang_12 (llvmPackages_12.clang ,llvmPackages_12.libstdcxxClang ,llvmPackages_latest.clang ,llvmPackages_latest.libstdcxxClang)
- llvmPackages_12.clangNoLibc (llvmPackages_latest.clangNoLibc)
- llvmPackages_12.clangNoLibcxx (llvmPackages_latest.clangNoLibcxx)
- llvmPackages_12.clangUseLLVM (llvmPackages_latest.clangUseLLVM)
- llvmPackages_12.compiler-rt (llvmPackages_12.compiler-rt-libc ,llvmPackages_12.compiler-rt-no-libc ,llvmPackages_latest.compiler-rt ,llvmPackages_latest.compiler-rt-libc ,llvmPackages_latest.compiler-rt-no-libc)
- llvmPackages_12.libcxxClang (llvmPackages_latest.libcxxClang)
- llvmPackages_12.libcxxStdenv (llvmPackages_latest.libcxxStdenv)
- llvmPackages_12.stdenv (llvmPackages_latest.stdenv)

---

all failures are due to full /tmp
