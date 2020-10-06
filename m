From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] monero{,-gui}: 0.16.0.3 -> 0.17.0.1
Date: Tue, 06 Oct 2020 06:20:07 +0000
Message-ID: <99662.c704055786@nixpkgs.nixlore.dev>
In-Reply-To: <99662@nixpkgs.nixlore.dev>
References: <99662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99662#issuecomment-704055786
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thank you. I have been tracking the release of monero-gui but it caught me sleeping.
Uhm, monero-gui is not building
```
  src/libwalletqt/QRCodeImageProvider.cpp:29:10: fatal error: QrCode.hpp: No such file or directory
     29 | #include "QrCode.hpp"
        |          ^~~~~~~~~~~~
  compilation terminated.
  make: *** [Makefile:2078: QRCodeImageProvider.o] Error 1
  make: *** Waiting for unfinished jobs....
```
