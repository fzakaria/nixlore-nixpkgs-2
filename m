From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Sat, 30 Apr 2022 12:31:40 +0000
Message-ID: <170946.c1113981132@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1113981132
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At e2d150f6b17175c16b8bfeb452790efb1170bf44 mingw fails to build...

```
error: builder for '/nix/store/nl2vwg5k1m1wldgnh5wch0qcbzirlxk3-mingw-w64-i686-w64-mingw32-9.0.0.drv' failed with exit code 2;
       last 10 log lines:
       > i686-w64-mingw32-dlltool: failed to open temporary head file: D3DCompiler_dll_h.o: No such file or directory
       > make[3]: *** [Makefile:83807: lib32/libd3dcompiler_36.a] Error 1
       > mv -f crt/.deps/lib32_libucrt_extra_a-ucrtbase_compat.Tpo crt/.deps/lib32_libucrt_extra_a-ucrtbase_compat.Po
       > rm lib32/libapi-ms-win-core-winrt-registration-l1-1-0.a lib32/libapi-ms-win-core-winrt-error-l1-1-1.a lib32/libapi-ms-win-ro-typeresolution-l1-1-0.a lib32/libapi-ms-win-core-winrt-error-l1-1-0.a lib32/libapi-ms-win-core-winrt-l1-1-0.a lib32/libapi-ms-win-core-winrt-roparameterizediid-l1-1-0.a lib32/libapi-ms-win-core-synch-l1-2-0.a lib32/libapi-ms-win-core-winrt-robuffer-l1-1-0.a lib32/libapi-ms-win-core-winrt-string-l1-1-0.a
       > make[3]: Leaving directory '/build/mingw-w64-v9.0.0/mingw-w64-crt'
       > make[2]: *** [Makefile:13841: all] Error 2
       > make[2]: Leaving directory '/build/mingw-w64-v9.0.0/mingw-w64-crt'
       > make[1]: *** [Makefile:364: all-recursive] Error 1
       > make[1]: Leaving directory '/build/mingw-w64-v9.0.0'
       > make: *** [Makefile:305: all] Error 2
       For full logs, run 'nix log /nix/store/nl2vwg5k1m1wldgnh5wch0qcbzirlxk3-mingw-w64-i686-w64-mingw32-9.0.0.drv'.
```
