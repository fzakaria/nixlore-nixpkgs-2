From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql11Packages.pgrouting: 3.0.2 -> 3.1.0
Date: Thu, 27 Aug 2020 18:46:47 +0000
Message-ID: <96431.c682125805@nixpkgs.nixlore.dev>
In-Reply-To: <96431@nixpkgs.nixlore.dev>
References: <96431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96431#issuecomment-682125805
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds good for me!
```
[ 99%] Linking CXX shared library lib/libpgrouting-3.1.so
[100%] Built target update_files
[100%] Built target pgrouting-3.1
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wjw6g6jk0gj438f03gd5rp7gwmgv1dq9-pgrouting-3.1.0
shrinking /nix/store/wjw6g6jk0gj438f03gd5rp7gwmgv1dq9-pgrouting-3.1.0/lib/libpgrouting-3.1.so
strip is /nix/store/0x8pbk0578knfpxf9gbl0lhmpynh2947-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjw6g6jk0gj438f03gd5rp7gwmgv1dq9-pgrouting-3.1.0/lib
patching script interpreter paths in /nix/store/wjw6g6jk0gj438f03gd5rp7gwmgv1dq9-pgrouting-3.1.0
checking for references to /build/ in /nix/store/wjw6g6jk0gj438f03gd5rp7gwmgv1dq9-pgrouting-3.1.0...
building '/nix/store/76z6kaqpigpygrzpac1lz976yfijsfag-postgresql-and-plugins-11.7.drv'...
created 630 symlinks in user environment
```
```
create EXTENSION pgrouting;
CREATE EXTENSION
select * from pgr_version();
┌─────────────┐
│ pgr_version │
├─────────────┤
│ 3.1.0       │
└─────────────┘
```
