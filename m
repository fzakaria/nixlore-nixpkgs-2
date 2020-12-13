From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OptiX in Blender
Date: Sun, 13 Dec 2020 20:04:37 +0000
Message-ID: <106848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106848
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Feature request**
As the title says, enable OptiX in Blender. I considered adding OptiX as a package request, but it seems like Nvidia wants to be the only one to distribute that package.

**How Arch linux has implemented it**
I looked at the PKGBUILD of Blender for arch, and they package OptiX with the blender package. [source](https://github.com/archlinux/svntogit-community/blob/packages/blender/trunk/PKGBUILD)

**How the Blender documentation suggests implementing it**
[This](https://wiki.blender.org/wiki/Building_Blender/CUDA) page describes what needs to be done to activate OptiX in the build process. To summarize: Install OptiX SDK 7.0, and add the following build flags
```
WITH_CYCLES_DEVICE_OPTIX=ON
OPTIX_ROOT_DIR=/path/to/NVIDIA-OptiX-SDK-7.x.x-xxx
```

I could try implementing this myself, but I don't know if I'll succeed, since I'm very new to NixOS.
Would submitting a pull request where I've done my what I can be any helpful?

**Notify maintainers**
@cillianderoiste 
@veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106848
