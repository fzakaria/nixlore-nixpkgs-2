From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Mon, 08 Aug 2022 00:56:26 +0000
Message-ID: <182618.c1207531803@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1207531803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New batch of updates (beta):

- [x] librsvg is broken

```
error: failed to get `byteorder` as a dependency of package `librsvg v2.55.0 (/build/librsvg-2.55.0)`

Caused by:
  failed to load source for dependency `byteorder`

Caused by:
  Unable to update registry `crates-io`

Caused by:
  failed to update replaced source registry `crates-io`

Caused by:
  failed to read root of directory source: /build/librsvg-2.55.0/vendor

Caused by:
  No such file or directory (os error 2)
make[2]: *** [Makefile:1553: librsvg_c_api.la] Error 101
make[2]: Leaving directory '/build/librsvg-2.55.0'
make[1]: *** [Makefile:1076: all-recursive] Error 1
make[1]: Leaving directory '/build/librsvg-2.55.0'
make: *** [Makefile:711: all] Error 2
```
