From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlrctl: init at 0.2.1
Date: Sun, 23 May 2021 15:56:35 +0000
Message-ID: <123848.c846585016@nixpkgs.nixlore.dev>
In-Reply-To: <123848@nixpkgs.nixlore.dev>
References: <123848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123848#issuecomment-846585016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTBFS:
```
build flags: -j64 -l64
[19/21] Compiling C object wlrctl.p/keyboard.c.ootos.aon-generated_wlr-foreign-toplevel-management-unstable-v1-protocol.c.o
FAILED: wlrctl.p/keyboard.c.o 
gcc -Iwlrctl.p -I. -I.. -I../include -I/nix/store/vk1inpfffikdxraw16syv2iq71fmrcv2-wayland-1.19.0-dev/include -I/nix/store/qk9j926gbabw8yixii4lbfz74kgrvb3y-libxkbcommon-1.3.0-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 -Wno-unused-parameter -Wno-missing-braces '-DWLRCTL_VERSION="0.2.1"' -MD -MQ wlrctl.p/keyboard.c.o -MF wlrctl.p/keyboard.c.o.d -o wlrctl.p/keyboard.c.o -c ../keyboard.c
../keyboard.c: In function 'is_ascii':
../keyboard.c:83:14: error: comparison is always false due to limited range of data type [-Werror=type-limits]
   83 |   if (str[i] < 0) {
      |              ^
cc1: all warnings being treated as errors
```
