From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: fix creation on BTRFS and refactor assertions
Date: Wed, 18 Jan 2023 05:07:56 +0000
Message-ID: <194343.c1386496610@nixpkgs.nixlore.dev>
In-Reply-To: <194343@nixpkgs.nixlore.dev>
References: <194343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194343#issuecomment-1386496610
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gives me `swapon: /swapfile: skipping - it appears to have holes.` on zfs but it's not a regression

AFAIK, ZFS doesn't support swapfile, but swap volume could be used instead. https://wiki.archlinux.org/title/ZFS#Swap_volume
