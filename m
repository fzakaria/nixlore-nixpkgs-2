From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreboot-toolchain missing pkgconfig and ncurses
Date: Fri, 12 Aug 2022 21:39:26 +0000
Message-ID: <186344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186344
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to start `make menuconfig` when in an environment with `coreboot-toolchain.x64`, because it tells me that ncurses and pkg-config are missing.

```
❯ make menuconfig
*
* Unable to find the ncurses package.
* Install ncurses (ncurses-devel or libncurses-dev
* depending on your distribution).
*
* You may also need to install pkg-config to find the
* ncurses installed in a non-default location.
*
make: *** [build/util/kconfig/Makefile.real:210: build/util/kconfig/mconf-cfg] Error 1
```

@felixsinger

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186344
