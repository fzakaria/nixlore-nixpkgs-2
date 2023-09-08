From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Fri, 08 Sep 2023 11:37:56 +0000
Message-ID: <253914.c1711529488@nixpkgs.nixlore.dev>
In-Reply-To: <253914@nixpkgs.nixlore.dev>
References: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914#issuecomment-1711529488
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should create a PR, also better use `..}cc` instead of `..}gcc` as it's unnecessary to hardcode gcc in many cases.
