From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: symlink AAVMF.fd and OVMF.fd
Date: Wed, 25 Jan 2023 15:29:44 +0000
Message-ID: <212571.c1403800476@nixpkgs.nixlore.dev>
In-Reply-To: <212571@nixpkgs.nixlore.dev>
References: <212571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212571#issuecomment-1403800476
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I have is:
```nix
virtualisation.libvirtd = {
  enable = true;
  qemu.ovmf.enable = true;
}
```
