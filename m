From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 22 Apr 2022 01:23:25 +0000
Message-ID: <168826.c1105911723@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1105911723
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion is that we should not add device-specific image generation, and strive for standards-based booting. E.g. UEFI, though extlinux.conf-compatible is *adequate enough* for the time being.

Though this is a bit harder to resolve given the issue that the device requires a device-specific kernel. Again my opinion is that Nixpkgs shouldn't have vendor-specific kernels.

These are my opinions. Let's see what others think about that.

I'm not sure what is the best way forward to handle the device-specific kernels problem.

* * *

Note that for standards-based boot, I'll be glad to work with y'all to get a Tow-Boot build together (see https://github.com/Tow-Boot/Tow-Boot/pull/145)
