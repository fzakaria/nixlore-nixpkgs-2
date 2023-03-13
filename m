From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: make codesign_allocate available in PATH on aarch64-darwin
Date: Mon, 13 Mar 2023 11:24:05 +0000
Message-ID: <220966.c1465967027@nixpkgs.nixlore.dev>
In-Reply-To: <220966@nixpkgs.nixlore.dev>
References: <220966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220966#issuecomment-1465967027
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some weird errors, possibly unrelated:

```
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 385: /nix/store/1k90017xnj85sh6l88ms6ss1zpcsin5q-pypy3.9-7.3.11-env/bin/python: No such file or directory
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 386: read: : invalid file descriptor specification
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 387: fd: ambiguous redirect
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 385: /nix/store/yfri14p11w6xg6bkj5mj51bnjsqsxbm1-pypy3.9-7.3.11/bin/python: No such file or directory
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 386: read: : invalid file descriptor specification
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 387: fd: ambiguous redirect
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 385: /nix/store/1k90017xnj85sh6l88ms6ss1zpcsin5q-pypy3.9-7.3.11-env/bin/python: No such file or directory
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 386: read: : invalid file descriptor specification
/nix/store/n98x0gdw15nadflnx50ikxrajsv8jf01-stdenv-darwin/setup: line 387: fd: ambiguous redirect
building '/nix/store/5ssx3xqrvz22dfzw6lnwdmcrj88l9g9f-run-test-writers-pypy3-no-libs.drv'...
building '/nix/store/wvdh4fyyc71ijfm9z8anblrvsggzfxd9-run-test-writers-pypy3-bin.drv'...
building '/nix/store/pbjx33mni62gldfgxh1aj7a73vasavh9-run-test-writers-pypy3.drv'...
error: 3 dependencies of derivation '/nix/store/jr1zd7dz2s510hm5knzj6yrvzymq5va5-test-writers.drv' failed to build
```
