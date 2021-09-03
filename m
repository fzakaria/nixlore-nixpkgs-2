From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] telescope:0.4.1 -> 0.5.1
Date: Fri, 03 Sep 2021 08:39:04 +0000
Message-ID: <136028.c912366659@nixpkgs.nixlore.dev>
In-Reply-To: <136028@nixpkgs.nixlore.dev>
References: <136028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136028#issuecomment-912366659
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken on darwin:
```
Undefined symbols for architecture x86_64:
  "_explicit_bzero", referenced from:
      _recallocarray in recallocarray.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:523: pagebundler] Error 1
```
