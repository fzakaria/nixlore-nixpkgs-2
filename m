From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitterentropy: 3.3.1 -> 3.4.1
Date: Sun, 07 Aug 2022 13:45:19 +0000
Message-ID: <184249.c1207411654@nixpkgs.nixlore.dev>
In-Reply-To: <184249@nixpkgs.nixlore.dev>
References: <184249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184249#issuecomment-1207411654
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/agydgkmd87z4p9pgvjggsida5iksrh2k-rng-tools-6.15.drv' failed with exit code 2; last 10 log lines:
     97 |         pthread_join(thread_ctx->notime_thread_id, NULL);
        |                                ^~
  rngd_jitter.c:98:41: error: invalid use of undefined type 'struct jent_notime_ctx'
     98 |         pthread_attr_destroy(&thread_ctx->notime_pthread_attr);
        |                                         ^~
  make[2]: *** [Makefile:825: rngd-rngd_jitter.o] Error 1
  make[2]: Leaving directory '/build/source'
  make[1]: *** [Makefile:955: all-recursive] Error 1
  make[1]: Leaving directory '/build/source'
  make: *** [Makefile:480: all] Error 2
```
