From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Thu, 07 Sep 2023 23:16:36 +0000
Message-ID: <253914.c1710876904@nixpkgs.nixlore.dev>
In-Reply-To: <253914@nixpkgs.nixlore.dev>
References: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914#issuecomment-1710876904
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming the code has to built for running during build, if not then gcc is hardcoded wrongly and the build script should be fixed.

Like here https://github.com/NixOS/nixpkgs/blob/e6aa338820933e16090002fd3a8d029462d70134/pkgs/development/compilers/xa/dxa.nix#L25
