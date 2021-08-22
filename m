From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 22 Aug 2021 06:27:56 +0000
Message-ID: <135182.c903221071@nixpkgs.nixlore.dev>
In-Reply-To: <135182@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#issuecomment-903221071
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I managed to test by writing a simple C program:
```C
#include <stdio.h>

int main() {
    printf("Hello, distcc!\n");
    return 0;
}
```
and compiling it with `DISTCC_HOSTS="127.0.0.1:3632" DISTCC_VERBOSE=1 distcc gcc hello.c`

It works! :partying_face:
