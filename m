From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: riscv related fixes
Date: Fri, 10 Feb 2023 01:14:27 +0000
Message-ID: <214534.c1425043633@nixpkgs.nixlore.dev>
In-Reply-To: <214534@nixpkgs.nixlore.dev>
References: <214534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214534#issuecomment-1425043633
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to disable sdl support to test due to dependency failure.

Builds fine crossing from x86_64-linux to riscv64-linux, build/host platform is correctly recognized by build system, qemu-user support is discovered and built.
