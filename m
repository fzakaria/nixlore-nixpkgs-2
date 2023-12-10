From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkDerivation, bintools-wrapper: move `defaultHardeningFlags` determination to `bintools-wrapper`
Date: Sun, 10 Dec 2023 19:04:57 +0000
Message-ID: <259070.c1849052592@nixpkgs.nixlore.dev>
In-Reply-To: <259070@nixpkgs.nixlore.dev>
References: <259070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259070#issuecomment-1849052592
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking #253186 (which could also do with review) to correct the tests, `tests.hardeningFlags` do the expected thing for me on nixos x86_64, `pkgsCross.aarch64-multiplatform`, `pkgsLLVM` and `pkgsi686Linux` variants (required packages for those tests appear broken on `pkgsMusl` & `pkgsStatic` for now). `tests.hardeningFlags` tests that are expected to work on darwin (`*ExecTest`) do on macos 12 x86_64.
