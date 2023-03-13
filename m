From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scrcpy: 1.25 -> 2.0
Date: Mon, 13 Mar 2023 10:25:46 +0000
Message-ID: <220783.c1465878383@nixpkgs.nixlore.dev>
In-Reply-To: <220783@nixpkgs.nixlore.dev>
References: <220783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220783#issuecomment-1465878383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
../app/src/screen.c:821:13: error: expected expression
            bool ok = sc_screen_init_size(screen);
            ^
/nix/store/dkgjv2srx116b0f9qnp9vcy3jjk5f39q-clang-wrapper-11.1.0/resource-root/include/stdbool.h:15:14: note: expanded from macro 'bool'
#define bool _Bool
             ^
../app/src/screen.c:822:18: error: use of undeclared identifier 'ok'
            if (!ok) {
                 ^
1 warning and 2 errors generated.
ninja: build stopped: subcommand failed.
error: builder for '/nix/store/aisij7hlj1ssbcbnfwmm2pggrlrymxdz-scrcpy-2.0.drv' failed with exit code 1;
```

I don't know, seems upstream is not really testing darwin support. I would myself just mark it broken.
