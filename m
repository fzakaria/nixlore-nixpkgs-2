From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: default memorySize 384 -> 1024
Date: Sat, 20 Nov 2021 21:40:40 +0000
Message-ID: <146804.c974715358@nixpkgs.nixlore.dev>
In-Reply-To: <146804@nixpkgs.nixlore.dev>
References: <146804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146804#issuecomment-974715358
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opinions on setting it to `2047`? 2047 instead of 2048 because i saw this comment
```nixos/tests/nexus.nix:      { virtualisation.memorySize = 2047; # qemu-system-i386 has a 2047M limit```
https://bugs.launchpad.net/maas-test/+bug/1257891
