From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages:update to latest
Date: Sat, 10 Jun 2023 16:41:34 +0000
Message-ID: <237035.c1585731065@nixpkgs.nixlore.dev>
In-Reply-To: <237035@nixpkgs.nixlore.dev>
References: <237035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237035#issuecomment-1585731065
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin, `joplin` is the only package that started to fail, with the following error:
```
npm ERR! In file included from ../src/CanvasPattern.cc:6:
npm ERR! ../src/Image.h:18:10: fatal error: 'gif_lib.h' file not found
npm ERR! #include <gif_lib.h>
npm ERR!          ^~~~~~~~~~~
npm ERR! 1 error generated.
npm ERR! make: *** [canvas.target.mk:164: Release/obj.target/canvas/src/CanvasPattern.o] Error 1
npm ERR! gyp ERR! build error
npm ERR! gyp ERR! stack Error: `make` failed with exit code: 2
```
