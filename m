From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05]Build failure: uboot for riscv
Date: Wed, 31 May 2023 18:58:55 +0000
Message-ID: <235179.c1570762750@nixpkgs.nixlore.dev>
In-Reply-To: <235179@nixpkgs.nixlore.dev>
References: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179#issuecomment-1570762750
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

23.05 uses gcc 12 by default. `nixpkgs/nixos-23.05#pkgsCross.riscv64.ubootQemuRiscv64Smode` compiles fine for risc-v so it would be nice if you could provide a way to reproduce the problem.
