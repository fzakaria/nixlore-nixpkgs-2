From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rustup fix darwin build
Date: Fri, 21 May 2021 01:09:58 +0000
Message-ID: <123849.c845582054@nixpkgs.nixlore.dev>
In-Reply-To: <123849@nixpkgs.nixlore.dev>
References: <123849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123849#issuecomment-845582054
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is
```
 running: "/nix/store/4akw6n9a2f1cxwcwihzf1diblbyzhkkc-clang-wrapper-7.1.0/bin/cc" "-O3" "-ffunction-sect
  cargo:warning=In file included from xz-5.2/src/liblzma/common/filter_decoder.c:13:
  cargo:warning=In file included from xz-5.2/src/liblzma/common/filter_decoder.h:16:
  cargo:warning=In file included from xz-5.2/src/liblzma/common/common.h:16:
  cargo:warning=xz-5.2/src/common/sysdefs.h:24:11: fatal error: 'config.h' file not found
```
