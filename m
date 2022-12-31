From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.4 -> 4.5
Date: Sat, 31 Dec 2022 02:21:44 +0000
Message-ID: <208408.c1368149244@nixpkgs.nixlore.dev>
In-Reply-To: <208408@nixpkgs.nixlore.dev>
References: <208408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208408#issuecomment-1368149244
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15, `freeimage` fails to build with:

```
In file included from Source/FreeImage/PluginG3.cpp:23:
/nix/store/6qv4lp53iaqqilx2zwinxvlg51la3n90-libtiff-4.5.0-dev_private/include/tiffiop.h:49:10: fatal error: 'tif_hash_set.h' file not found
#include "tif_hash_set.h"
         ^~~~~~~~~~~~~~~~
```

Edit: happens on linux too
