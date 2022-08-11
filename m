From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Thu, 11 Aug 2022 11:34:17 +0000
Message-ID: <185742.c1211869313@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1211869313
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoding a libc is, I guess, part of cmake's "find libraries or headers" methods? That sounds like a very bad thing to hardcode at build time, since it would preclude correctly using something like `musl-gcc`, and makes little sense for cross-compiling... Meson looks this up from the compiler, yeah.
