From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap file created by the module not compatible with Linux 5.7
Date: Mon, 05 Oct 2020 14:59:41 +0000
Message-ID: <91986.c703688964@nixpkgs.nixlore.dev>
In-Reply-To: <91986@nixpkgs.nixlore.dev>
References: <91986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91986#issuecomment-703688964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect https://github.com/NixOS/nixpkgs/blob/c2bb4af48d26ed091e5674394bacbf8d488c7939/pkgs/os-specific/linux/kernel/patches.nix would be the right place to add a patch to, plus listing it in `pkgs/top-level/all-packages.nix` (search for `linux_5_7 = `).

For testing, you can use `boot.kernelPatches` NixOS option.
