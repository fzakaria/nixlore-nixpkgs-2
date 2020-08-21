From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate BLS files when GRUB is enabled
Date: Fri, 21 Aug 2020 17:21:22 +0000
Message-ID: <94038.c678400779@nixpkgs.nixlore.dev>
In-Reply-To: <94038@nixpkgs.nixlore.dev>
References: <94038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94038#issuecomment-678400779
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like there are a small number of patches in that customised GRUB:

 * https://aur.archlinux.org/cgit/aur.git/tree/?h=grub-blscfg

And it looks like the `blscfg` patch is in use at Fedora, among myriad other patches.

 * https://src.fedoraproject.org/rpms/grub2/blob/ecef1ed7b50ed05b65574c8b8815d7ae66e5a0a9/f/0089-blscfg-add-blscfg-module-to-parse-Boot-Loader-Specif.patch
 * https://src.fedoraproject.org/rpms/grub2/tree/ecef1ed7b50ed05b65574c8b8815d7ae66e5a0a9

Definitely out of scope, even of the out of scope proposal for this issue, but since GRUB's development is done at a glacial pace, it might be appropriate to start following another distro's GRUB development. I guess Fedora could a good one here.
