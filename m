From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roc-toolkit: init at master
Date: Sat, 25 Sep 2021 17:06:08 +0000
Message-ID: <139054.c927152462@nixpkgs.nixlore.dev>
In-Reply-To: <139054@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054#issuecomment-927152462
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--disable-libunwind` didn't work on darwin and darwin build failed with
```c
src/modules/roc_core/target_libunwind/roc_core/backtrace.cpp:10:10: fatal error: 'libunwind.h' file not found
#include <libunwind.h>
         ^~~~~~~~~~~~~
```
