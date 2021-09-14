From: "alsvartr" <alsvartr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia driver build failure on 5.14.1
Date: Tue, 14 Sep 2021 08:21:49 +0000
Message-ID: <137507.c918926469@nixpkgs.nixlore.dev>
In-Reply-To: <137507@nixpkgs.nixlore.dev>
References: <137507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137507#issuecomment-918926469
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is usually the case when a new kernel release happens (for example, see #130130). You can either use an older kernel for a bit until it's fixed, e.g.
> 
> ```
> boot.kernelPackages = pkgs.linuxPackages_5_13;
> ```
I don't like idea of version pinning (especially for kernel) - I'm stuck with old software and forced to maintain it (check newer version for build errors, etc) by myself. There is a bug and it should be fixed by a maintainer of derivative.
And as far as I know I can't choose different kernel derivative - e.g. linuxPackages_lte.
 
> …or you could try patching it. There seems to be a patch for 5.14 [here](https://github.com/Frogging-Family/nvidia-all/blob/master/patches/kernel-5.14.patch) if you're interested.

...Or this could be done by a maintainer ;)
