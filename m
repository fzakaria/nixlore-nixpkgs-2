From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 460.73.01 -> 470.57.02
Date: Mon, 02 Aug 2021 20:33:11 +0000
Message-ID: <130664.c891314166@nixpkgs.nixlore.dev>
In-Reply-To: <130664@nixpkgs.nixlore.dev>
References: <130664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130664#issuecomment-891314166
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nvngx.dll` and `_nvngx.dll` aren't installed, because the builder only installs libs ending in `.so`.
> Those dlls should probably be installed to `$out/lib/wine` according to the nvidia documentation.
> 
> steam/lutris may need some additional changes to get features like DLSS working.

Thanks for catching this, came here for this.  Perhaps we should create an issue for this? I'm worried unless someone sees this (or happens to read the driver changelogs as I did) this will slip through the cracks indefinitely.   I don't know anything about what changes may or may not be needed in wine/steam/etc (as mentioned in the notes).

Also perhaps some brave soul might investigate this :grin:.

FWIW from the link above:

> NGX for Proton and Wine (/usr/lib/nvidia/wine/nvngx.dll); (/usr/lib/nvidia/wine/_nvngx.dll);
> 
> NGX for Proton and Wine is a Microsoft Windows dynamic-link library used by Microsoft Windows applications which support NVIDIA DLSS.
> 
> In addition to driver-side support, changes to third-party software are required in order to support DLSS within Proton and Wine.
> 

---

Anything else that we know is missing ?
