From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.74.0 -> 7.76.1
Date: Fri, 02 Apr 2021 16:53:13 +0000
Message-ID: <118128.c812613606@nixpkgs.nixlore.dev>
In-Reply-To: <118128@nixpkgs.nixlore.dev>
References: <118128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118128#issuecomment-812613606
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes to nix do not fix the error:
```
running test tests/nix-channel.sh... [FAIL]
    unshare: unshare failed: Operation not permitted
...
1 out of 56 tests failed
make: *** [mk/tests.mk:12: installcheck] Error 1
builder for '/nix/store/4a0a91f50x1k81sg8nk98ydy60mf0gs5-nix-2.3.10.drv' failed with exit code 2
error: build of '/nix/store/4a0a91f50x1k81sg8nk98ydy60mf0gs5-nix-2.3.10.drv' failed

```
