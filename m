From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] samba: 4.17.7 -> 4.17.10
Date: Thu, 03 Aug 2023 11:28:23 +0000
Message-ID: <246092.c1663813954@nixpkgs.nixlore.dev>
In-Reply-To: <246092@nixpkgs.nixlore.dev>
References: <246092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246092#issuecomment-1663813954
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this earlier line most likely belongs to the error as well (a different attempt had them consecutive):
```
/nix/store/pndi5gr1b9p591vmr7dvijymi8faclck-binutils-2.40/bin/ld: cannot find -lvlc_vdpau: No such file or directory
```

but it's not like I can make any kind of connection to samba update.
