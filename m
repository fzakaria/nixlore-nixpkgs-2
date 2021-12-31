From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2021-03-21 -> 2021-12-25
Date: Fri, 31 Dec 2021 07:05:01 +0000
Message-ID: <152243.c1003290576@nixpkgs.nixlore.dev>
In-Reply-To: <152243@nixpkgs.nixlore.dev>
References: <152243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152243#issuecomment-1003290576
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you. i still get errors

```
building '/nix/store/vzna59knldckaqkg9a2777m5hjmvhsw7-home-manager-2021-12-25.drv'...
builder for '/nix/store/vzna59knldckaqkg9a2777m5hjmvhsw7-home-manager-2021-12-25.drv' failed with exit code 127; last 10 log lines:
  unpacking source archive /nix/store/lpl4wa13lgzyl6wx12s5q33xwh04viv0-source
  source root is source
  patching sources
  configuring
  no configure script, doing nothing
  installing
  install: creating directory '/nix/store/c5ymkcnjqnn216rkwqc1zxsiyp1jspg3-home-manager-2021-12-25'
  install: creating directory '/nix/store/c5ymkcnjqnn216rkwqc1zxsiyp1jspg3-home-manager-2021-12-25/bin'
  '/nix/store/lpl4wa13lgzyl6wx12s5q33xwh04viv0-source/home-manager/home-manager' -> '/nix/store/c5ymkcnjqnn216rkwqc1zxsiyp1jspg3-home-manager-2021-12-25/bin/home-manager'
  /nix/store/lwcfw5vyjlzrs35k1hanv21j1q2s5c5w-stdenv-linux/setup: line 1375: msgfmt: command not found
cannot build derivation '/nix/store/j7p83k8fqpb11kc9hc4mpjsx6arnlrnz-review-shell.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j7p83k8fqpb11kc9hc4mpjsx6arnlrnz-review-shell.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/152243

1 package failed to build:
home-manager
```
