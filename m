From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Sun, 16 Oct 2022 23:45:53 +0000
Message-ID: <191665.c1280096872@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#issuecomment-1280096872
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For curious people, here's a determinism analysis on the root partition in a `legacy+gpt` disk image, you can see that GUIDs are fixed: https://files.lahfa.xyz/private/diffoscope-make-disk-image-ext4-diff.html (as GitHub do not enable HTML uploading.)
I need to fix the boot partition GUIDs so that GRUB configuration do not change.
