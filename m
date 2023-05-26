From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Fri, 26 May 2023 19:36:10 +0000
Message-ID: <233836.c1564842373@nixpkgs.nixlore.dev>
In-Reply-To: <233836@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#issuecomment-1564842373
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 94%] Generating avrdude.info
Undefined subroutine &Locale::Messages::dgettext called at /nix/store/n80nqbxmqnx0k3x0kx2zj87s4xy1ia1q-texi2html-5.0/bin/texi2html line 29628.
make[2]: *** [src/doc/CMakeFiles/html.dir/build.make:78: src/doc/avrdude-html/avrdude.html] Error 2
make[1]: *** [CMakeFiles/Makefile2:343: src/doc/CMakeFiles/html.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 94%] Built target info
[ 96%] Built target dvi
[ 98%] Built target pdf
[ 98%] Built target ps
make: *** [Makefile:136: all] Error 2
```
