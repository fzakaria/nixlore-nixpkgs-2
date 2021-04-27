From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Tue, 27 Apr 2021 17:29:22 +0000
Message-ID: <117081.c827782004@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-827782004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, now it fails with less clear error:

```
    Finished release [optimized + debuginfo] target(s) in 5m 01s
/nix/store/14s1hh53dr8xkvxq3vs5rm9i6nnk4kar-cctools-port-949.0.1/bin/ranlib: file: .libs/librsvg_c_api.a(_rsvg_dummy.o) has no symbols
ranlib: file: .libs/librsvg_c_api.a(_rsvg_dummy.o) has no symbols
warning: ranlib: warning for library: .libs/librsvg_c_api.a the table of contents is empty (no object file members in the library define global symbols)
  CCLD     librsvg-2.la
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
  CCLD     rsvg-convert
  GISCAN   Rsvg-2.0.gir
  GICOMP   Rsvg-2.0.gir
 VAPIGEN librsvg-2.0.vapi
GdkPixbuf-2.0.gir:6346.55-6346.55: error: The symbol `GModule' could not be found
make[2]: *** [/nix/store/zc1llkjhjwqz9nv9a50a8hyjpqdpw21a-vala-0.52.2/share/vala/Makefile.vapigen:61: librsvg-2.0.vapi] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-librsvg-2.50.4.drv-0/librsvg-2.50.4'
make[1]: *** [Makefile:1276: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-librsvg-2.50.4.drv-0/librsvg-2.50.4'
make: *** [Makefile:827: all] Error 2
builder for '/nix/store/6ph2scihzblq2pd0h86aicjvjzd3nrnx-librsvg-2.50.4.drv' failed with exit code 2
```
