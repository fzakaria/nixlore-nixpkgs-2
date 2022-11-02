From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] krun updates
Date: Wed, 02 Nov 2022 06:24:43 +0000
Message-ID: <199104.c1299638289@nixpkgs.nixlore.dev>
In-Reply-To: <199104@nixpkgs.nixlore.dev>
References: <199104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199104#issuecomment-1299638289
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 199104` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libkrunfw

Error log:
```
find: 'standard output': Broken pipe
find: write error
make[2]: *** [kernel/Makefile:158: kernel/kheaders_data.tar.xz] Error 127
make[2]: *** Waiting for unfinished jobs....
```
Possible fix: https://github.com/Frogging-Family/linux-tkg/pull/144

Also failing on hydra: https://hydra.nixos.org/build/196378429
