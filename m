From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tillitis-{gateware,firmware,qemu}: init at 23.03.1
Date: Fri, 21 Apr 2023 21:41:28 +0000
Message-ID: <227404.c1518359567@nixpkgs.nixlore.dev>
In-Reply-To: <227404@nixpkgs.nixlore.dev>
References: <227404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227404#issuecomment-1518359567
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The emulator works!

```
$ nix build -f . -L on_kgpe.tillitis-qemu.passthru.run && ./result
char device redirected to /dev/pts/19 (label chrid)
Hello, I'm firmware with tk1_name0:0x746b3120 tk1_name1:0x6d6b6466 tk1_version:0x00000001
```

PR submitted upstream to rebase their qemu fork to v8.0.0:

- https://github.com/tillitis/qemu/pull/16
