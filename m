From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: Building with `clang++` using `libcxx`/`-stdlib=libc++` fails
Date: Thu, 03 Aug 2023 16:45:36 +0000
Message-ID: <214524.c1664309757@nixpkgs.nixlore.dev>
In-Reply-To: <214524@nixpkgs.nixlore.dev>
References: <214524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214524#issuecomment-1664309757
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Re @LogicalOverflow) I have a proposed fix for the __cxxabi_config.h issue on llvmPackages_16: https://github.com/NixOS/nixpkgs/pull/246577 -- currently I'm inserting an additional include search dir for it. I also don't know if this is the best approach or alternatively if that header (and friends?) should be copied into libcxx or similar.
