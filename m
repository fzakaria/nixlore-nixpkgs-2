From: "in-pursuit-of-ash" <in-pursuit-of-ash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualising AArch64 with UEFI - virt-manager complains about insufficient block storage
Date: Sun, 29 May 2022 14:17:22 +0000
Message-ID: <175202.c1140458565@nixpkgs.nixlore.dev>
In-Reply-To: <175202@nixpkgs.nixlore.dev>
References: <175202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175202#issuecomment-1140458565
X-GitHub-Login: in-pursuit-of-ash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more research, the OVMF arch indeed seems to be the cause, so now I am trying to obtain OVMF for aarch64.

I still don't know what exactly does the file contain, but it seems like it should not depend on anything that would cause problems when using an OVMF file from another distro. I'd prefer to use the one provided by NixOS, but so far I have been unsuccessful at cross-compiling the `OVMF` package because it depends on `edf2`, which seems to have broken dependencies for cross-compilation.
