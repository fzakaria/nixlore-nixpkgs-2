From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_s2geometry:_0.9.0_=E2=86=92_0.11.1,_enable_on_d?= =?utf-8?q?arwin?=
Date: Mon, 28 Nov 2022 06:49:04 +0000
Message-ID: <203123.c1328617534@nixpkgs.nixlore.dev>
In-Reply-To: <203123@nixpkgs.nixlore.dev>
References: <203123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203123#issuecomment-1328617534
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203123` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pure-maps

  1 package built:

- s2geometry
```
error: builder for '/nix/store/qyphjxppjiz4bkg5vz77dzkvnx9ndn29-pure-maps-3.1.1.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /build/source/build/src/pure-maps_autogen/EWIEGA46WW/moc_locationmodel.cpp:10,
       >                  from /build/source/build/src/pure-maps_autogen/mocs_compilation.cpp:8:
       > /nix/store/hbwrbpj61kpmcx2cnprw4r2kxk7x4nbf-s2geometry-0.10.0/include/s2/s2point.h:21:10: fatal error: absl/hash/hash.h: No such file or directory
       >    21 | #include "absl/hash/hash.h"
       >       |          ^~~~~~~~~~~~~~~~~~
       > compilation terminated.
```
