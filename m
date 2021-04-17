From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "grub2: Properly disable zfs by default"
Date: Sat, 17 Apr 2021 15:16:30 +0000
Message-ID: <119708.c821838794@nixpkgs.nixlore.dev>
In-Reply-To: <119708@nixpkgs.nixlore.dev>
References: <119708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119708#issuecomment-821838794
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I am not sure why grub zfs support is needed if you don't boot from zfs...

I don't use zfs so I don't know if this is actually the case.

I think @quyse https://github.com/NixOS/nixpkgs/pull/99386#issuecomment-798813567 meant they want to boot from zfs but the documentation doesn't specify you have to set `boot.initrd.supportedFilesystems = ["zfs"]` to do so. I changed the wiki documentation (although it's not needed for now)

>  Well nevertheless now it is impossible to have zfs specified in any mounts and not have grub with zfs unless you force it not to.

I know but better than before which was always enabling zfs support. Also this could probably be changed at some point in time but then there would need to be release notes and probably waiting a few releases. I'm not interested in doing that though right now as I'm not using zfs at all.
