From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Sat, 23 Apr 2022 01:08:14 +0000
Message-ID: <168826.c1107121966@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1107121966
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My opinion is that we should not add device-specific image generation, and strive for standards-based booting. E.g. UEFI, though extlinux.conf-compatible is _adequate enough_ for the time being.
> 
> Though this is a bit harder to resolve given the issue that the device requires a device-specific kernel. Again my opinion is that Nixpkgs shouldn't have vendor-specific kernels.
> 
> These are my opinions. Let's see what others think about that.
> 
> I'm not sure what is the best way forward to handle the device-specific kernels problem.
> 
> Note that for standards-based boot, I'll be glad to work with y'all to get a Tow-Boot build together (see [Tow-Boot/Tow-Boot#145](https://github.com/Tow-Boot/Tow-Boot/pull/145))

I completely agree, I personally don't think this PR should be merged until we either get u-boot fixed or tow-boot going.
