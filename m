From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: manual: add missing steps to NIXOS_LUSTRATE instructions
Date: Tue, 30 Jun 2020 12:14:31 +0000
Message-ID: <91164.c651753470@nixpkgs.nixlore.dev>
In-Reply-To: <91164@nixpkgs.nixlore.dev>
References: <91164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91164#issuecomment-651753470
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with this process, so I can say these instructions require an explanation on what's going on.

For instance, I would mention to backup and recreate the bootloader, and I would do this by *copying* with `cp -r /boot`. I don't understand what simply moving /boot would achive, as everything under /boot/efi would get wiped anyway. Or am I misunderstanding this?

Also, `/dev/nvme0n1p1` is the name, specifically, of your disk: this should be made clear or abstracted away from the instruction.

Finally, is this procedure applicable/different under a non-EFI system? This should be mentioned.
