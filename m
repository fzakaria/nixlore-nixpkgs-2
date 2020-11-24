From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restinio: init at 0.6.8.1
Date: Tue, 24 Nov 2020 22:30:25 +0000
Message-ID: <94460.c733270548@nixpkgs.nixlore.dev>
In-Reply-To: <94460@nixpkgs.nixlore.dev>
References: <94460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94460#issuecomment-733270548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 94460` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- restinio

![image](https://user-images.githubusercontent.com/7258858/100159529-35fea480-2eae-11eb-809e-28592b4efbb6.png)
```
96% tests passed, 1 tests failed out of 27

Total Test time (real) =   0.16 sec

The following tests FAILED:
         13 - _unit.test.start_stop (Failed)
Errors while running CTest
make: *** [Makefile:149: test] Error 8
builder for '/nix/store/6shn01fhjkksvdhgvm6wvp8vipp3x3f2-restinio-0.6.8.1.drv' failed with exit code 2
error: build of '/nix/store/6shn01fhjkksvdhgvm6wvp8vipp3x3f2-restinio-0.6.8.1.drv' failed
```
