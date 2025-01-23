From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub (2) seems to not support zstd compressed kernel
Date: Thu, 23 Jan 2025 02:17:40 +0000
Message-ID: <249357.c2608705310@nixpkgs.nixlore.dev>
In-Reply-To: <249357@nixpkgs.nixlore.dev>
References: <249357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249357#issuecomment-2608705310
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aawilson - Oof; I remember this ticket but have forgotten details.  I most likely built a NixOS kernel using [its configuration](https://nixos.wiki/wiki/Linux_kernel) as described under "Custom configuration" (a kernel path with null patch).

However, that's not going to be helpful if you're not on NixOS.  Back in my Debian days, I generally pulled kernel.org sources and manually ran `make oldconfig`/`make menuconfig` to set up the configuration, but that was already the old-fashioned way, and it likely more work than you want to do.  I suspect the something along the lines of the [Ubuntu custom kernel instructions](https://wiki.ubuntu.com/Kernel/BuildYourOwnKernel) would be a good starting point.
