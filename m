From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update firmware partition with generic-extlinux-compatible
Date: Tue, 02 Aug 2022 14:06:06 +0000
Message-ID: <108048.c1202648050@nixpkgs.nixlore.dev>
In-Reply-To: <108048@nixpkgs.nixlore.dev>
References: <108048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108048#issuecomment-1202648050
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to copying and pasting the configuration.nix file that was recommended in the wiki a year ago or so, I used to have both the pi loader and extlinux enabled. This caused everything to be duplicated in both partitions and some bootloader issues that really don't matter much at this point and I unknowingly carried for a while. 

When upgrading to 22.05 it warned me this is not supported and I chose the u-boot path, which made me discover this quirk.
I resorted to downloading the latest sd image and manually copying all files to the FIRMWARE partition. 

I think a/the intended usecase would be to mount the partition labeled FIRMWARE to /boot and re-enable the pi bootloader, like ie. you would do on Archlinuxarm or a no frills EFI system install.

I really like the u-boot + extlinux thing though, so I will do the manual update thing for a while.
