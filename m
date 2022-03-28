From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Mon, 28 Mar 2022 00:57:42 +0000
Message-ID: <157129.c1080069589@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1080069589
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fails to build for me
```
nix profile install github:muscaln/nixpkgs/tinygo-0.22.0#tinygo
error: builder for '/nix/store/6lhjxxk64x2g011kayci09919cvv439y-tinygo-0.22.0.drv' failed with exit code 2;
       last 10 log lines:
       >          ^~~~~~~~~~
       > /build/source/lib/compiler-rt/lib/builtins/fp_lib.h:24:10: fatal error: 'stdint.h' file not found
       > #include <stdint.h>
       >          ^~~~~~~~~~
       > 1 error generated.
       > 1 error generated.
       > 1 error generated.
       > error: failed to build /build/source/lib/compiler-rt/lib/builtins/absvsi2.c: exit status 1
       > FAIL
       > make: *** [Makefile:311: smoketest] Error 1

```
