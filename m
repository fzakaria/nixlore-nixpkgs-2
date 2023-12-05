From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_mcfgthreads_git_=E2=86=92_1.5-ga.2?=
Date: Tue, 05 Dec 2023 23:30:30 +0000
Message-ID: <233099.c1841794932@nixpkgs.nixlore.dev>
In-Reply-To: <233099@nixpkgs.nixlore.dev>
References: <233099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233099#issuecomment-1841794932
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint of GCC 13, for which the patch should becomes obsolete. And indeed it is applied only to GCC < 13 and already omitted for GCC 13: https://github.com/NixOS/nixpkgs/blob/19b79e77c6f2af55aa0d069cd67362be677140e5/pkgs/development/compilers/gcc/patches/default.nix#L157
