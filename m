From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Wed, 08 Feb 2023 02:27:38 +0000
Message-ID: <214943.c1421889333@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#issuecomment-1421889333
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/n8vhfsy5b7dlc8r26w2qydi0i36z7dss-qtpbfimageplugin-2.3.drv' failed with exit code 2;
       last 10 log lines:
       > compilation terminated.
       > make: *** [Makefile:420: font.o] Error 1
       > make: *** [Makefile:417: textpointitem.o] Error 1
       > make: *** [Makefile:427: textitem.o] Error 1
       > [libprotobuf WARNING /build/source/src/google/protobuf/compiler/parser.cc:646] No syntax specified for the proto file: vector_tile.proto. Please use 'syntax = "proto2";' or 'syntax = "proto3";' to specify a syntax version. (Defaulted to proto2 syntax.)
       > src/function.cpp:2:10: fatal error: QJsonObject: No such file or directory
       >     2 | #include <QJsonObject>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make: *** [Makefile:407: function.o] Error 1
       For full logs, run 'nix log /nix/store/n8vhfsy5b7dlc8r26w2qydi0i36z7dss-qtpbfimageplugin-2.3.drv'.
```
