From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 should respect boot.loader.raspberrypi.* options
Date: Wed, 24 Nov 2021 19:26:33 +0000
Message-ID: <146199.c978161135@nixpkgs.nixlore.dev>
In-Reply-To: <146199@nixpkgs.nixlore.dev>
References: <146199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146199#issuecomment-978161135
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to use the raspberry + raspberry kernel + raspberry prebuilt device-tree-overlays and focus on configuring the rootfs part of the system.

If you rebuild your system using `boot.linuxPackages = linux_rpi3;` (written from memory) that should get you ~98% of the way there. *As long as you don't need device tree overlays*.

If you have precise questions or issues, I'd be glad to look into them. In that case, open an issue, ping me. 

For device tree overlays, there is a solution, but nothing out of the box *at the current time*. But it can be made to work with not that much effort (all the hard work was already figured out earlier this year).

> seem reasonable if the documentation and/or the tooling (maybe separate from nixpkgs, e.g. the nixos-hardware repo) for building complete system images improves.

Yes. The intention will not be to leave the few user using it out of options.
