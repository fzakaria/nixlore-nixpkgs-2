From: "erykwieliczko" <erykwieliczko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Wed, 22 May 2024 00:35:44 +0000
Message-ID: <239490.c2123656098@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-2123656098
X-GitHub-Login: erykwieliczko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  services.desktopManager.plasma6.enable = true;
  services.spice-vdagentd.enable = true;
  services.qemuGuest.enable = true;
```
This makes VM guest resize work for me, at least for Plasma 6 Wayland sessions.

`pkgs-unstable`

EDIT: Also seems to require Virtio GPU, seems not to work on QXL for me.
