From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk 32bit
Date: Tue, 21 Jul 2020 16:07:20 +0000
Message-ID: <93027.c661952788@nixpkgs.nixlore.dev>
In-Reply-To: <93027@nixpkgs.nixlore.dev>
References: <93027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93027#issuecomment-661952788
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be the right way to do this with nix?

The possibilities I see are:
1. Build with `-DCMAKE_C_FLAGS=-m32 -DCMAKE_CXX_FLAGS=-m32`
2. Use the nix i686 toolchain (working amdvlk here: https://github.com/Flakebi/nixpkgs/commit/71f08eb979ca2de060e2717c0a1c83e5703b8ef1, can be used as `pkgsi686Linux.amdvlk`)

A disadvantage of 2. is that it does not support lto.
