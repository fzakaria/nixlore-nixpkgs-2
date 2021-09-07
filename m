From: "cherusk" <cherusk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option boot.loader.grub.memtest86.enable not taking effect for iso image builds
Date: Tue, 07 Sep 2021 06:31:35 +0000
Message-ID: <136891.c914029901@nixpkgs.nixlore.dev>
In-Reply-To: <136891@nixpkgs.nixlore.dev>
References: <136891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136891#issuecomment-914029901
X-GitHub-Login: cherusk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr you phrased it more accurately than I had done. :heavy_check_mark: 

> and the tooling in the modules system would need to be reworked to work better

I agree. That's quite a copious effort. Hence, for now, could we just add the passmark memtest efi binary as it's done for open memtest86+ https://github.com/NixOS/nixpkgs/blob/7e9b0dff974c89e070da1ad85713ff3c20b0ca97/nixos/modules/installer/cd-dvd/iso-image.nix#L163? Can be optional also.
