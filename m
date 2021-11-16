From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config doesn't "respect" mount options
Date: Tue, 16 Nov 2021 12:36:55 +0000
Message-ID: <146177.c970231287@nixpkgs.nixlore.dev>
In-Reply-To: <146177@nixpkgs.nixlore.dev>
References: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177#issuecomment-970231287
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Mic92!

Yes this has indeed been happening with grub, I couldn't find options to mirror systemd-boot to multiple drives as you can with grub so i "had" to choose grub.

I should also indeed change my partition layout so that the kernels don't reside on the efi partition. With that said I also think since NixOS is pretty much "parition as you like" when installing (No partition walkthrough) many people will have this because they didn't quite get the memo regarding this when they set their systems up (like myself).

I lost my bootloader at least once a day until i deployed the script, then the mount option. And now I've been going weeks w/o losing it, so I'm as certain as I can be (which isn't that much i guess, me being a relative beginner and all).

I will swap the grub partition for ext4 one drive at a time, but I would consider this still something that's broken.
