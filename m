From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cling is packaged in a way that makes it slightly inconvenient to work with an external clang
Date: Sat, 18 Dec 2021 15:45:42 +0000
Message-ID: <107970.c997220405@nixpkgs.nixlore.dev>
In-Reply-To: <107970@nixpkgs.nixlore.dev>
References: <107970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107970#issuecomment-997220405
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone wishes to put the efforts to update cling, it should be updated to `0.9.0` as of writing and it's a bit hard to do that since the llvm cling needs requires a lot of patches. For reference, this guy is maintaining a debian package of both patched llvm and cling:

Patched LLVM/Clang 9: [salsa.debian.org/dimitry-ishenko/llvm-toolchain-9](https://salsa.debian.org/dimitry-ishenko/llvm-toolchain-9)
Patched cling: [dimitry-ishenko-cpp/cling](https://github.com/dimitry-ishenko-cpp/cling)

He helped me here:

https://github.com/jupyter-xeus/xeus-cling/issues/400#issuecomment-995976872
