From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] development/libraries/glibc: work around glibc tuple-parsing bug
Date: Fri, 18 Mar 2022 05:14:54 +0000
Message-ID: <163401.c1072040396@nixpkgs.nixlore.dev>
In-Reply-To: <163401@nixpkgs.nixlore.dev>
References: <163401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163401#issuecomment-1072040396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcc error is:

```
cc1: fatal error: /tmp/nix-build-glibc-static-mips64el-unknown-linux-muslabi64-2.33-108.drv-0/build/libc-modules.h: No such file or directory
```

... but that seems to be just a side effect of the unrecognized host tuple.
