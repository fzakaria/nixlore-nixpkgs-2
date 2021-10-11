From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS kernel modules have ballooned in size
Date: Mon, 11 Oct 2021 20:04:56 +0000
Message-ID: <140851.c940403981@nixpkgs.nixlore.dev>
In-Reply-To: <140851@nixpkgs.nixlore.dev>
References: <140851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140851#issuecomment-940403981
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This is a big problem for ZFS users with small /boot partitions, because assuming a zpool is the rest of the disk, it's not possible to shrink the zpool to add more space to /boot, so updates are just impossible.
