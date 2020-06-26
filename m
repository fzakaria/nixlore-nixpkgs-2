From: "SoftwareApe" <SoftwareApe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build with alternate compilers (Clang) on Ubuntu 18.04
Date: Fri, 26 Jun 2020 10:53:05 +0000
Message-ID: <91561.c650117230@nixpkgs.nixlore.dev>
In-Reply-To: <91561@nixpkgs.nixlore.dev>
References: <91561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91561#issuecomment-650117230
X-GitHub-Login: SoftwareApe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I can reproduce the issue with
```cpp
#include <cstdio>

int main(void) {
    printf("Hello Nix!");
    return 0;
}
```
and c++ -I/usr/include/x86_64-linux-gnu test.cpp

However this doesn't help me. Since I don't know how to get these from the path.
