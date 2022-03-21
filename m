From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation
Date: Mon, 21 Mar 2022 22:37:43 +0000
Message-ID: <165074.c1074489998@nixpkgs.nixlore.dev>
In-Reply-To: <165074@nixpkgs.nixlore.dev>
References: <165074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165074#issuecomment-1074489998
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked to master for testing)

`pkgsCross.aarch64-multiplatform.nodejs-17_x` on nixos x86_64:

```
configure: error: argument --dest-cpu: invalid choice: 'aarch64' (choose from 'arm', 'arm64', 'ia32', 'mips', 'mipsel', 'mips64el', 'ppc', 'ppc64', 'x64', 'x86', 'x86_64', 's390x', 'riscv64', 'loong64')
```
