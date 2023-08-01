From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang can't build Windows executables: "unsupported option '-fPIC' for target 'i386-pc-windows-msvc18.0.0'"
Date: Tue, 01 Aug 2023 04:53:54 +0000
Message-ID: <246436.c1659565127@nixpkgs.nixlore.dev>
In-Reply-To: <246436@nixpkgs.nixlore.dev>
References: <246436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246436#issuecomment-1659565127
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I have read https://nixos.wiki/wiki/C#Get_a_compiler_without_default_libc and https://ryantm.github.io/nixpkgs/stdenv/stdenv/#cc-wrapper and still don't understand how I can just disable the wrapper. Those documents reference things like `gcc-unwrapped` but there doesn't seem to be a `clang-unwrapped`.~~ It's `llvmPackages.clang-unwrapped`, I was missing the `llvmPackages.` part.
