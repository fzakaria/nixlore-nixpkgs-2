From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix incorrect upgrade to new `jsonStateLine`
Date: Mon, 06 Jul 2020 23:02:28 +0000
Message-ID: <92520.c654505822@nixpkgs.nixlore.dev>
In-Reply-To: <92520@nixpkgs.nixlore.dev>
References: <92520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92520#issuecomment-654505822
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
00000000: 6772 7562 0a32 2e30 340a 6e6f 0a2f 6465  grub.2.04.no./de
00000010: 762f 6469 736b 2f62 792d 6964 2f61 7461  v/disk/by-id/ata
00000020: 2d4d 6963 726f 6e5f 3131 3030 5f4d 5446  -Micron_1100_MTF
00000030: 4444 414b 3235 3654 424e 5f31 3731 3631  DDAK256TBN_17161
00000040: 3645 3743 3245 410a 2f62 6f6f 740a       6E7C2EA./boot.
```

So "just" the normal trailing newline, but perl assumes it is another line with content?
