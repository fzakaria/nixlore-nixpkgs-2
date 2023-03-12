From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvmPackages_git.llvm: run the tests on macOS
Date: Sun, 12 Mar 2023 20:18:20 +0000
Message-ID: <220759.c1465290310@nixpkgs.nixlore.dev>
In-Reply-To: <220759@nixpkgs.nixlore.dev>
References: <220759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220759#issuecomment-1465290310
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why is there ofborg-eval errors.

```
The following tests FAILED:
         15 - mutex_is_actually_mutex_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
error: builder for '/nix/store/3v5dx5yhjq0djccja8637swzbkh5w514-aws-c-common-0.8.9.drv' failed with exit code 2;
```

So probably not related.

@OfBorg eval
