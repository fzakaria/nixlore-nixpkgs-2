From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Tue, 14 Nov 2023 17:46:19 +0000
Message-ID: <239490.c1810803666@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-1810803666
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spice-vgagent` is automatically started when https://search.nixos.org/options?channel=23.05&show=xdg.autostart.enable&from=0&size=50&sort=relevance&type=packages&query=xdg.autostart is set.

My other settings it is working with

- `servises.qemuGuest.enable = true;`
- I have no video driver set explicitly in the VM
- virtio as Video in virt-manager

Edit: this is still unreliable for me.
Most of the time I have to run `spice-vdagent` after login to get auto-resize working.

Edit. this isn't an issue for me since about a year (now 2025-03-20)
