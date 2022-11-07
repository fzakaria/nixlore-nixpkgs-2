From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt514.qt5.qtwebengine: fix build
Date: Mon, 07 Nov 2022 19:35:25 +0000
Message-ID: <200027.c1306093189@nixpkgs.nixlore.dev>
In-Reply-To: <200027@nixpkgs.nixlore.dev>
References: <200027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200027#issuecomment-1306093189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, fails with:

``` 
/nix/store/039g378vc3pc3dvi9dzdlrd0i4q93qwf-binutils-2.39/bin/ld: /nix/store/7nj3aalxzr1d50x56i6kq01ml6sd1cg9-x265-3.5/lib/libx265.so.199: undefined reference to `std::__throw_bad_array_new_length()@GLIBCXX_3.4.29'
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:78: ../../libexec/QtWebEngineProcess] Error 1
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.14.2/src/process'
make[1]: *** [Makefile:103: sub-process-make_first] Error 2
make[1]: *** Waiting for unfinished jobs....
```
