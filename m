From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualising AArch64 with UEFI - virt-manager complains about insufficient block storage
Date: Sun, 29 May 2022 16:54:22 +0000
Message-ID: <175202.c1140486268@nixpkgs.nixlore.dev>
In-Reply-To: <175202@nixpkgs.nixlore.dev>
References: <175202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175202#issuecomment-1140486268
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have eventually got `edf2` building, but I gave up on fixing `OVMF`.
To my happiness, when I downloaded AAVMF from Fedora's repos (https://fedora.pkgs.org/36/fedora-updates-aarch64/edk2-aarch64-20220221gitb24306f15daa-4.fc36.noarch.rpm.html), everything works as expected.

I am still interested in cross-compiling OVMF with nix, but I'll open a new issue for that.
