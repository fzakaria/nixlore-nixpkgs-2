From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FileNotFoundError: [Errno 2] No such file or directory: '/boot/efi/nixos'
Date: Fri, 06 Oct 2023 07:47:38 +0000
Message-ID: <222116.c1750137611@nixpkgs.nixlore.dev>
In-Reply-To: <222116@nixpkgs.nixlore.dev>
References: <222116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222116#issuecomment-1750137611
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system (using an Arm board's BSP kernel), this option got added without me doing anything. Either way, the problem should be easily fixable by switching from using `efi` to `EFI`
