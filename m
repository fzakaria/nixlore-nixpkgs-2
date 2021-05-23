From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iso-image: Fix issues with UEFI installer image
Date: Sun, 23 May 2021 01:24:21 +0000
Message-ID: <124076.c846486435@nixpkgs.nixlore.dev>
In-Reply-To: <124076@nixpkgs.nixlore.dev>
References: <124076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124076#issuecomment-846486435
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haha! detecting as `(hd0,msdos2)` breaks themes here! An artificial reproducer!

So I guess the issue was that GRUB detected itself as `(hd0,msdos2)`. (For the theme issue.)

File names are lowercased when `ls`'d! This differs from the iso FS.
