From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: symlink AAVMF.fd and OVMF.fd
Date: Sat, 28 Jan 2023 20:25:16 +0000
Message-ID: <212571.c1407479106@nixpkgs.nixlore.dev>
In-Reply-To: <212571@nixpkgs.nixlore.dev>
References: <212571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212571#issuecomment-1407479106
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> <loader readonly="yes" type="pflash">/run/libvirt/nix-ovmf/OVMF_CODE.fd</loader>
>     <nvram>/var/lib/libvirt/qemu/nvram/Windows_VARS.fd</nvram>

Thank you a lot, this works
