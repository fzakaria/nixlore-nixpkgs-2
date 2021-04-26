From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross bootstrap tools have broken stackprotector support
Date: Mon, 26 Apr 2021 22:33:20 +0000
Message-ID: <113977.c827185253@nixpkgs.nixlore.dev>
In-Reply-To: <113977@nixpkgs.nixlore.dev>
References: <113977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113977#issuecomment-827185253
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, this is actually making it into nixpkgs for me. E.g. the cross compiler I grab [here](https://github.com/NixOS/nixpkgs/issues/101651) gives a gcc cross compiler from x8664 to riscv64. When I try to compile a kernel with that cross compiler toolchain (riscv64-unknown-linux-gnu-*), I get stack protector errors at link time (exactly as you've described). I'm not sure which stage gcc this is; perhaps this is completely different. I just pattern matched on the error you've described.
