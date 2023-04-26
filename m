From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: pull in missing libgcc.so dependency
Date: Wed, 26 Apr 2023 07:10:39 +0000
Message-ID: <228219.c1522899973@nixpkgs.nixlore.dev>
In-Reply-To: <228219@nixpkgs.nixlore.dev>
References: <228219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228219#issuecomment-1522899973
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dmd` bootstrap binary now gets `patchelf`ed successfully. But the `dmd` fails one test in testsuite:

```
       > FAILED targets:
       > - runnable_cxx/cppa.d
       > make: *** [Makefile:210: run_all_tests] Error 1
```

At least we have some forward progress.
