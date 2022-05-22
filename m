From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 23:18:30 +0000
Message-ID: <173909.c1134016220@nixpkgs.nixlore.dev>
In-Reply-To: <173909@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#issuecomment-1134016220
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 approvals
bash and sway compile successfully
bash cross-compiles
output diffs look ok (checked with [diffing](https://github.com/Artturin/diffing))

therefore i will soon merge 

diffs checked by doing  `git diff --name-only HEAD HEAD~6 | rev | cut -d '/' -f 2 | rev > attrlist` then cleaned it up manually
and then ran `diffing --force --file attrlist`

```
nukeReferences
pkg-config
perl
python
expat
glibc
gmp
isl
libelf
libffi
libidn2
libmpc
libunistring
mpfr
zlib
autoconf-archive
autoconf
automake
binutils
gnum4
libtool
patchelf
pkg-config
texinfo
bison
linuxHeaders
bzip2
xz
file
which
```
