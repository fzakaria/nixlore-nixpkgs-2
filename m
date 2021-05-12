From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: added sound.hdaJackRetask option
Date: Wed, 12 May 2021 10:39:10 +0000
Message-ID: <122497.c839667816@nixpkgs.nixlore.dev>
In-Reply-To: <122497@nixpkgs.nixlore.dev>
References: <122497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122497#issuecomment-839667816
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did not work on my laptop, and I imagine on others too.
Also early patching, adding files to `hardware.firmware`, would require to recompile the kernel with `CONFIG_SND_HDA_PATCH_LOADER=y`.

Finally some guides would ask to only fix some pins,like the one I've followed, and a module would allow more flexibility in module placement.

I don't know how to write udev rules especially to trigger after device creation. Hell, I don't even know what device to look for!
