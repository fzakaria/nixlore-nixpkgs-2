From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite raspberrypi-builder.sh based on extlinux
Date: Tue, 01 Sep 2020 04:41:20 +0000
Message-ID: <91295.c684218477@nixpkgs.nixlore.dev>
In-Reply-To: <91295@nixpkgs.nixlore.dev>
References: <91295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91295#issuecomment-684218477
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error... look familiar to anyone?

```
Linking Setup ...
/nix/store/2ns4qjpj9hp7y18wcag909vm81y6wyan-binutils-2.31.1/bin/ld.gold: out of memory
collect2: error: ld returned 1 exit status

out of memory allocating 52864 bytes after a total of 18446743524305431976 bytes
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
`cc' failed in phase `Linker'. (Exit code: 1)
builder for '/nix/store/fq6kbw9a37syv0bcsc4cd1gpi24z71bg-trifecta-2.1.drv' failed with exit code 1
```
