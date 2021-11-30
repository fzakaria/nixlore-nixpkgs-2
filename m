From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: increase /boot sizes to 100MB
Date: Tue, 30 Nov 2021 04:29:42 +0000
Message-ID: <147967.c982275392@nixpkgs.nixlore.dev>
In-Reply-To: <147967@nixpkgs.nixlore.dev>
References: <147967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147967#issuecomment-982275392
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

built all the tests and only grub1 fails
```
vm-test-run-installer-grub1> machine: must succeed: mkswap /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1-part1 -L swap
vm-test-run-installer-grub1> machine # [   10.064746] systemd[1]: Finished Networking Setup.
vm-test-run-installer-grub1> machine # [   10.066487] systemd[1]: Starting Extra networking commands....
vm-test-run-installer-grub1> machine # [   10.073307] systemd[1]: Finished Extra networking commands..
vm-test-run-installer-grub1> machine # [   10.073948] systemd[1]: Reached target Network.
vm-test-run-installer-grub1> machine # mkswap: cannot open /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1-part1: No such file or directory
```

but it succeeded after i tried it again ~2 times
