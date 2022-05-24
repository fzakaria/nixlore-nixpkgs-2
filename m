From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Tue, 24 May 2022 12:44:32 +0000
Message-ID: <137877.c1135874653@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1135874653
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah no I misread my builds slightly. Whether you use `pkgsLLVM` or not, it builds `aarch64-unknown-linux-gnu-stage-static-gcc-debug-11.2.0`. What it *doesn't* build with `pkgsLLVM` is `aarch64-unknown-linux-gnu-stage-final-gcc-debug-11.2.0`, and that's the one that fails. Regardless, `pkgsCross.aarch64-multiplatform.pkgsLLVM` is at least *close* to working :P
