From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] binutils: 2.35.1 -> 2.38
Date: Mon, 23 Aug 2021 13:28:02 +0000
Message-ID: <134917.c903768593@nixpkgs.nixlore.dev>
In-Reply-To: <134917@nixpkgs.nixlore.dev>
References: <134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134917#issuecomment-903768593
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks cross-compiling `gcc` from `aarch64` to `armv7l` (tried `nix-build -A pkgs.pkgsCross.armv7l-hf-multiplatform.stdenv` on `aarch64` host), see [gcc.log](https://github.com/NixOS/nixpkgs/files/7032247/gcc.log).
`x86_64` -> `armv7l` and `x86_64` -> `aarch64` is working fine.
