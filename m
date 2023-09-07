From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Thu, 07 Sep 2023 23:18:02 +0000
Message-ID: <253914.c1710877806@nixpkgs.nixlore.dev>
In-Reply-To: <253914@nixpkgs.nixlore.dev>
References: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914#issuecomment-1710877806
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that this either way still compiles the file for `x86-64`
```shell
$ file result/lib/klipper/chelper/c_helper.so
result/lib/klipper/chelper/c_helper.so: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, with debug_info, not stripped
```

I'm a little out of my depth. How do I make it compile the binary for the target platform?
