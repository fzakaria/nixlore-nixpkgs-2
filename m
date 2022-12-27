From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minizip2 -> minizip-ng: 2.10.6 -> 3.0.7
Date: Tue, 27 Dec 2022 22:27:39 +0000
Message-ID: <205689.c1366220965@nixpkgs.nixlore.dev>
In-Reply-To: <205689@nixpkgs.nixlore.dev>
References: <205689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205689#issuecomment-1366220965
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:
```
/tmp/nix-build-minizip-ng-3.0.7.drv-0/source/mz_strm_libcomp.c:16:10: fatal error: 'compression.h' file not found
#include <compression.h>
         ^~~~~~~~~~~~~~~
1 error generated.
```
This is why I set `-DMZ_LIBCOMP=OFF`
