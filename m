From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix cross-compilation
Date: Wed, 25 Nov 2020 07:05:21 +0000
Message-ID: <104775.c733511397@nixpkgs.nixlore.dev>
In-Reply-To: <104775@nixpkgs.nixlore.dev>
References: <104775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104775#issuecomment-733511397
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the compiler on the target doesn't seem to work,

```
reMarkable: ~/ /nix/store/j9s0lgiszr2sy8x270hdhgjqsab432ni-chicken-5.2.0-armv7l-unknown-linux-gnueabihf/bin/csc hello.scm                                                            
sh: armv7l-unknown-linux-gnueabihf-armv7l-unknown-linux-gnueabihf-gcc: command not found

Error: shell command terminated with non-zero exit status 32512: 'armv7l-unknown-linux-gnueabihf-armv7l-unknown-linux-gnueabihf-gcc' 'hello.c' -o 'hello.o' -c  -fno-strict-aliasing -fwrapv -DHAVE_CHICKEN_CONFIG_H -DC_ENABLE_PTABLES -Os -fomit-frame-pointer -I/nix/store/j9s0lgiszr2sy8x270hdhgjqsab432ni-chicken-5.2.0-armv7l-unknown-linux-gnueabihf/include/chicken
```
