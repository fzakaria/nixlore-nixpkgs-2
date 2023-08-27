From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Sun, 27 Aug 2023 13:35:08 +0000
Message-ID: <127902.c1694670843@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1694670843
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LLVM breakage is unrelated to emacs. LLVM6 is ancient and actualy due for removal but we need it for building a non-crashing macport some reason. LLVM6 does not support modern aarch64-darwin, it's no surprise that it's broken.

Given the status of LLVM6, macport will soon be broken on x86_64-darwin too.
