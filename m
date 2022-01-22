From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa doesn't seem to be installing libva_mesa_drv (aka, hardware-accel'd video decode on radeonsi isn't enabled)
Date: Sat, 22 Jan 2022 02:26:03 +0000
Message-ID: <156125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156125
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As far as I can tell, we don't have things setup for AMD APU users to have accelerated video playback. Let's fix that!

I don't see any evidence of mesa's libva driver being installed on my Radeon/RyzenAPU system.

I'm not sure exactly what's required, I'm wondering if just providing `libva` will get mesa's configure to pick it up, I don't see an explicit libva-related config option in the AUR package. (But also, maybe we're just missing an explicit copy out of the build dir.)

ref: https://github.com/archlinux/svntogit-packages/blob/627b5b2cffa9113ac00870ab26837a2d0fe8376f/trunk/PKGBUILD#L149

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156125
