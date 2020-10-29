From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conv{bin,img,font}: init at {3.0,8.3,1.0}
Date: Thu, 29 Oct 2020 12:38:28 +0000
Message-ID: <102017.c718725414@nixpkgs.nixlore.dev>
In-Reply-To: <102017@nixpkgs.nixlore.dev>
References: <102017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102017#issuecomment-718725414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102017` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- convbin
- convfont
- convimg

All build with similar error:
```
building
build flags: SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash
gcc -c src/appvar.c -Wall -Wno-unused-but-set-variable -O3 -DNDEBUG -DLOG_BUILD_LEVEL=3 -flto -I./src/deps/libyaml/include -o obj/appvar.o
/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: gcc: command not found
make: *** [Makefile:103: obj/appvar.o] Error 127
```
