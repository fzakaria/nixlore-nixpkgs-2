From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.1.22 -> 6.1.26
Date: Tue, 10 Aug 2021 08:49:32 +0000
Message-ID: <132223.c895849721@nixpkgs.nixlore.dev>
In-Reply-To: <132223@nixpkgs.nixlore.dev>
References: <132223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132223#issuecomment-895849721
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I the only who experience `NS_ERROR_FAILURE (0x80004005)` when starting virtual machines after this update?
I have this in dmesg after each try to launch a VM:
```
[41222.555383] vboxdrv: 0000000000000000 VMMR0.r0
[41222.629042] vboxdrv: 0000000000000000 VBoxDDR0.r0
[41222.696571] VMSVGA FIFO[55108]: segfault at f8 ip 00007f7d54346ab9 sp 00007f7cba11cbe0 error 4 in libX11.so.6.4.0[7f7d54342000+8c000]
[41222.696598] Code: 74 05 48 89 ef ff d0 48 83 c4 08 b8 01 00 00 00 5b 5d c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 40 00 55 48 89 fd 53 48 83 ec 08 <48> 8b 87 f8 00 00 00 a8 02 0f 85 a2 00 00 00 48 8b 87 f8 00 00 00
```
