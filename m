From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_5_4.wireguard: fix cross build
Date: Sat, 03 Sep 2022 15:58:29 +0000
Message-ID: <189599.c1236149807@nixpkgs.nixlore.dev>
In-Reply-To: <189599@nixpkgs.nixlore.dev>
References: <189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189599#issuecomment-1236149807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose older kernel versions no longer work with wireguard?

```
2 packages marked as broken and skipped:
linuxKernel.packages.hardkernel_4_14.wireguard linuxPackages_hardkernel_latest.wireguard

3 packages failed to build:
linuxKernel.packages.linux_4_14.wireguard linuxPackages_4_14_hardened.wireguard linuxKernel.packages.linux_4_9.wireguard
```
