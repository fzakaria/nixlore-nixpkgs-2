From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Sun, 01 May 2022 14:44:36 +0000
Message-ID: <169729.c1114255838@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1114255838
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading `intel-graphics-compiler` and therefore `intel-compute-runtime`, `spirv-llvm-translator`, `spirv-tools`, `spirv-headers`, `opencl-lang` and `glslang` seems to do the trick for me https://github.com/calbrecht/f4s-fixups/blob/main/flake.nix#L22-L179

BUT, i don't really have a clue what i'm doing...
