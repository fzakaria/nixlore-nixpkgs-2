From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config doesn't "respect" mount options
Date: Tue, 16 Nov 2021 08:54:44 +0000
Message-ID: <146177.c970055482@nixpkgs.nixlore.dev>
In-Reply-To: <146177@nixpkgs.nixlore.dev>
References: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177#issuecomment-970055482
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I would recommend for grub to use a boot filesystem different from EFI i.e. ext4 instead of fat32, which should be much safer to operated. So that EFI only contains grub and the actual `/boot` would store kernels and boot entries on a sane filesystem.
