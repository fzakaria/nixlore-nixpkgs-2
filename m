From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: fix build on certain platforms
Date: Sat, 09 Jul 2022 09:54:15 +0000
Message-ID: <180478.c1179515637@nixpkgs.nixlore.dev>
In-Reply-To: <180478@nixpkgs.nixlore.dev>
References: <180478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180478#issuecomment-1179515637
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`curl.withCheck` builds for me, macos 10.15.

`pkgsCross.riscv64.curl` and `pkgsCross.aarch64-multiplatform.curl` build for me happily, nixos x86_64.
