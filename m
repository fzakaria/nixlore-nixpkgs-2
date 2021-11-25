From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_13.libcxx: fix darwin build
Date: Thu, 25 Nov 2021 11:04:33 +0000
Message-ID: <147289.c979098013@nixpkgs.nixlore.dev>
In-Reply-To: <147289@nixpkgs.nixlore.dev>
References: <147289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147289#issuecomment-979098013
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is now ready for review. LLVM, Clang, and libcxx all built successfully after I replaced `llvmPackages_12.stdenv` with `llvmPackages_11.stdenv`.
