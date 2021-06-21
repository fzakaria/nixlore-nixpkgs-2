From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: build fails on aarch64-darwin
Date: Mon, 21 Jun 2021 17:36:25 +0000
Message-ID: <127608.c865220282@nixpkgs.nixlore.dev>
In-Reply-To: <127608@nixpkgs.nixlore.dev>
References: <127608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127608#issuecomment-865220282
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be the build failure:

```
10775 /private/tmp/nix-build-openmpi-4.1.1.drv-0/ccg7QqR8.s:13:15: error: index must be an integer in range [-256, 255].
10776         ldr     x2, [x2, ___stack_chk_guard];momd
10777                          ^
10778 /private/tmp/nix-build-openmpi-4.1.1.drv-0/ccg7QqR8.s:28:15: error: index must be an integer in range [-256, 255].
10779         ldr     x0, [x0, ___stack_chk_guard];momd
```
