From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.30.5 -> 2.33.1
Date: Sun, 05 Sep 2021 19:15:30 +0000
Message-ID: <136763.c913212233@nixpkgs.nixlore.dev>
In-Reply-To: <136763@nixpkgs.nixlore.dev>
References: <136763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136763#issuecomment-913212233
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64
```
builder for '/nix/store/75xxdm4rinqsnq5fa0xhy479hgkr404g-faustPhhysicalModeling-2.20.2.drv' failed with exit code 2; last 10 log lines:
        start prepare2
  
      end prepare2 (duration : 0.000102997)
  
  end generateCode (duration : 0.21615)
  bass.cpp:13257:10: fatal error: bass.h: No such file or directory
  13257 | #include <bass.h>
        |          ^~~~~~~~
  compilation terminated.
  make: *** [Makefile:223: bass.o] Error 1
```
seems to be a new failure.
