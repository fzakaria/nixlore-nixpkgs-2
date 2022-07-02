From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygobject3: fix build when cross-compiling
Date: Sat, 02 Jul 2022 21:42:37 +0000
Message-ID: <179891.c1172966170@nixpkgs.nixlore.dev>
In-Reply-To: <179891@nixpkgs.nixlore.dev>
References: <179891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179891#issuecomment-1172966170
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the cross failure with `nix-build -A pkgsCross.aarch64-multiplatform.python310Packages.pygobject3`, but the PR doesn't fix it for me.

It fails during the configuration phase: ``meson: line 3: syntax error near unexpected token `lambda'``
