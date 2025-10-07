From: "ngandrass" <ngandrass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Tue, 07 Oct 2025 12:31:27 +0000
Message-ID: <148197.c3376679782@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-3376679782
X-GitHub-Login: ngandrass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think splitting package like Arch and Alpine does is still the best solution moving forward. Arch's [linux-firmware-intel](https://archlinux.org/packages/core/any/linux-firmware-intel/) is just about 100MB for example, still 5 times smaller than NixOS.

That would be very useful indeed. We now require specific Intel firmware to be present for our newer systems but including `linux-firmware` blows up the final image from 0.9 GiB to 1.7 GiB. This is a significant increase for us since we do parallel netboot of up to 250 clients with these images.
