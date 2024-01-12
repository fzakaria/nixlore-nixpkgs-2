From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aarch64 SD images missing pi-zero-2.dtb file require to boot.
Date: Fri, 12 Jan 2024 05:29:48 +0000
Message-ID: <216886.c1888459722@nixpkgs.nixlore.dev>
In-Reply-To: <216886@nixpkgs.nixlore.dev>
References: <216886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216886#issuecomment-1888459722
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been a minute since I had a chance to play with this, but the hydra images @ https://hydra.nixos.org/job/nixos/release-23.11/nixos.sd_image_new_kernel_no_zfs.aarch64-linux now boot on my Pi Zero 2W without needing to copy dtb files, though I'm missing or forgetting a step as plugging an OTG adapter isn't working with my keyboard.

One thing to note the **no_zfs** work, however the other build https://hydra.nixos.org/job/nixos/release-23.11/nixos.sd_image.aarch64-linux, which I presume use zfs, don't work on my pi.

Going to close this since it seems the original defect is now solved. :beers:
