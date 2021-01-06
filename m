From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bladerf fails to build
Date: Wed, 06 Jan 2021 14:05:42 +0000
Message-ID: <108585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108585
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

libbladeRF fails to build on the nixos-unstable channel and latest master:
```
/build/source/host/libraries/libbladeRF/src/board/bladerf1/bladerf1.c: In function 'bladerf1_open':
/build/source/host/libraries/libbladeRF/src/board/bladerf1/bladerf1.c:841:38: error: implicit conversion from 'enum <anonymous>' to 'enum <anonymous>' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wenum-conversion-Werror=enum-conversion8;;]
  841 |     dev->flash_arch->status          = STATE_UNINITIALIZED;
      |                                      ^
```**Notify maintainers**

@Mic92 @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108585
