From: "erykwieliczko" <erykwieliczko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen resize not working in QEMU/KVM Plasma guest
Date: Sun, 14 Jun 2026 03:06:51 +0000
Message-ID: <239490.c4700534972@nixpkgs.nixlore.dev>
In-Reply-To: <239490@nixpkgs.nixlore.dev>
References: <239490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239490#issuecomment-4700534972
X-GitHub-Login: erykwieliczko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's the only remote desktop protocol I've found that is perfectly usable even on a crappy internet connection.

I'm pretty sure that SPICE pales in comparison with solutions hosted on the VM itself. I'd be very surprised if Virtio-GPU with Sunshine is a worse experience than SPICE over LAN. Or for RustDesk to be a worse experience than SPICE over the internet.

Remote-desktop-built-into-VMM sounds ok if your VM breaks and you're stuck at a console, not for day-to-day use.
Besides, if SPICE is deprecated you can still use it, right? They aren't removing it.
