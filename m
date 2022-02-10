From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] thc-hydra: 9.2 -> 9.3
Date: Thu, 10 Feb 2022 21:49:02 +0000
Message-ID: <158563.c1035557005@nixpkgs.nixlore.dev>
In-Reply-To: <158563@nixpkgs.nixlore.dev>
References: <158563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158563#issuecomment-1035557005
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For trace, Darwin build failure is:

```session
In file included from hydra-vnc.c:9:
./hydra-mod.h:74:6: error: 'TARGET_OS_IPHONE' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
#if (TARGET_OS_IPHONE && __LP64__) || TARGET_OS_WATCH
     ^
./hydra-mod.h:74:39: error: 'TARGET_OS_WATCH' is not defined, evaluates to 0 [-Werror,-Wundef-prefix=TARGET_OS_]
#if (TARGET_OS_IPHONE && __LP64__) || TARGET_OS_WATCH
                                      ^
2 errors generated.
make: *** [Makefile:80: hydra-vnc.o] Error 1
```
