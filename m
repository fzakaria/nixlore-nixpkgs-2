From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS boot support is broken for Virtio drives with unassigned serial numbers
Date: Wed, 22 Mar 2023 18:40:19 +0000
Message-ID: <156897.c1480079924@nixpkgs.nixlore.dev>
In-Reply-To: <156897@nixpkgs.nixlore.dev>
References: <156897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156897#issuecomment-1480079924
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is because by-id aliases are human-readable and used by many
Root on ZFS guides.  For example, if, on a physical server, a disk
fails, you will be able to look up the serial number of the failed disk
in zpool status and replace it.

ZFS does not care about this, you can set it to /dev/ if necessary.  But
then the output will be /dev/sda /dev/nvme0 /dev/vda, etc.

"Paul S." ***@***.***> writes:

> Ok, I get the point. Was there any specific motivation to make the defaults as restricted as they are at the moment? 
>
> Also, maybe, the boot error message should mention this option?..
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/156897#issuecomment-1479966240
> You are receiving this because you commented.
>
> Message ID: ***@***.***>
