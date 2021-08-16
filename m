From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: arithmetic fixes
Date: Mon, 16 Aug 2021 18:17:50 +0000
Message-ID: <130597.c899719375@nixpkgs.nixlore.dev>
In-Reply-To: <130597@nixpkgs.nixlore.dev>
References: <130597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130597#issuecomment-899719375
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for all intention-revealing, in my opinion `-i` is also a non-local wait-what waiting to happen (although it is true that in this case it should not happen becaue we only assign good integers, but …)

And `(( ))` was already used, so using it more consistently shouldn't hurt.

Have you checked any cross-compilation? 

(In the ideal world we would have a full-cross test where architecture A builds a cross-compiler from B to C, the it is run in Qemu-emulated B, then the output is checked on Qemu-emulated C; but I am not aware of such a test easily available; `pkgsCross` could be used for some one-step tests, though)
