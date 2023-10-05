From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: drop manual -lgcc_s flag
Date: Thu, 05 Oct 2023 04:36:25 +0000
Message-ID: <257420.c1748018885@nixpkgs.nixlore.dev>
In-Reply-To: <257420@nixpkgs.nixlore.dev>
References: <257420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257420#issuecomment-1748018885
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.ofborg.org/?key=nixos/nixpkgs.257420&attempt_id=00b64271-aa9e-4de7-9290-86cf3d147789

```
error: builder for '/nix/store/5y4d2rfy0p8q278czch1a4fhdfkrfri0-check-x86_64-unknown-linux-musl-0.15.2.drv' failed with exit code 2;
       last 10 log lines:
       >                  from libcompat.c:21:
       > /nix/store/kgnb85sbyv0vckwrr2dnydw68dni840x-fortify-headers-1.1alpine3/include/stdio.h:80:1: error: 'vsnprintf' undeclared here (not in a function); did you mean 'vsprintf'?
       >    80 | _FORTIFY_FN(vsnprintf) int vsnprintf(char * _FORTIFY_POS0 __s, size_t __n,
       >       | ^~~~~~~~~~~
       > compilation terminated due to -Wfatal-errors.
       > make[2]: *** [Makefile:421: libcompat.lo] Error 1
       > make[2]: Leaving directory '/build/check-0.15.2/lib'
       > make[1]: *** [Makefile:566: all-recursive] Error 1
       > make[1]: Leaving directory '/build/check-0.15.2'
       > make: *** [Makefile:412: all] Error 2
       For full logs, run 'nix log /nix/store/5y4d2rfy0p8q278czch1a4fhdfkrfri0-check-x86_64-unknown-linux-musl-0.15.2.drv'.
error: 1 dependencies of derivation '/nix/store/7c0i715hp7z9ymgjzjwgc5kxld617vk5-kbd-x86_64-unknown-linux-musl-2.6.2.drv' failed to build
```

unrelated
