From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` doesn't create a proper swapfile on btrfs
Date: Wed, 09 Feb 2022 19:47:39 +0000
Message-ID: <156829.c1034131967@nixpkgs.nixlore.dev>
In-Reply-To: <156829@nixpkgs.nixlore.dev>
References: <156829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156829#issuecomment-1034131967
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with this yesterday, which seems to work (or at least you can follow the general pattern): https://github.com/n8henrie/nixos-btrfs-pi/blob/d36415a67d3f2c86a5ebfaff0e35cf14a2c822f0/make_swap.sh

I have `@swap` as a separate subvolume, nothing else on it. Once you've run this to create the swapfile, it seems to mount and function properly from there on out.

But yes, it would be nice if this were taken care of automatically.

EDIT: Fix link
