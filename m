From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.63 -> 1.4.64
Date: Thu, 27 Jan 2022 20:12:43 +0000
Message-ID: <157021.c1023599838@nixpkgs.nixlore.dev>
In-Reply-To: <157021@nixpkgs.nixlore.dev>
References: <157021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157021#issuecomment-1023599838
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/syrkxl1xnkfwq1lgsg27b2fh4lvnvmy6-lighttpd-1.4.64.drv' failed with exit code 2; last 10 log lines:
               && CCRandomGenerateBytes(&u, sizeof(u)) == kCCSuccess) {
                                                          ^
  rand.c:390:49: error: use of undeclared identifier 'kCCSuccess'
      if (CCRandomGenerateBytes(&i, sizeof(i)) == kCCSuccess)
                                                  ^
  4 errors generated.
  make[3]: *** [Makefile:4339: t_test_mod-rand.o] Error 1
  make[2]: *** [Makefile:1768: all] Error 2
  make[1]: *** [Makefile:470: all-recursive] Error 1
  make: *** [Makefile:400: all] Error 2
```
