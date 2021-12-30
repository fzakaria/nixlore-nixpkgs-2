From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: 0.6 -> 0.7
Date: Thu, 30 Dec 2021 14:39:19 +0000
Message-ID: <152714.c1003057270@nixpkgs.nixlore.dev>
In-Reply-To: <152714@nixpkgs.nixlore.dev>
References: <152714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152714#issuecomment-1003057270
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 152714` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openrgb

Error output:
```
> dependencies/hueplusplus-1.0.0/src/EntertainmentMode.cpp:24:10: fatal error: mbedtls/certs.h: No such file or directory
>    24 | #include "mbedtls/certs.h"
>       |          ^~~~~~~~~~~~~~~~~
> compilation terminated.
> make: *** [Makefile:2861: EntertainmentMode.o] Error 1
> make: *** Waiting for unfinished jobs....

```
