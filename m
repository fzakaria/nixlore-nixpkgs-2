From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux config: SoundWire generic machine driver
Date: Mon, 10 Jan 2022 03:43:03 +0000
Message-ID: <154233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154233
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Linux config: enable SND_SOC_INTEL_SOUNDWIRE_SOF_MACH module**
_Enable for SND_SOC_INTEL_SOUNDWIRE_SOF_MACH kernel module. This is used on some 10/11th gen Intel laptops such as the XPS 17 97[00|10]_

_Enable SND_SOC_INTEL_USER_FRIENDLY_LONG_NAMES as well - this is required dep_

###### Motivation for this change
The Dell XPS 9700 and 9710 laptops do not have sound without this module. Also, on my 9710, the kernel hung on shutdown without enabling. I'd expect other laptops use this driver as well

Requested by nixos-hardware admin
https://github.com/NixOS/nixos-hardware/pull/356#discussion_r780736351

#### Arch
enabled in 2020
https://github.com/archlinux/svntogit-packages/commit/f3941c580a8df8b67a49da87e9ee786a3695a292

#### Ubuntu
I was unable to find to correct git repo for Ubuntu's configuration but booted a Ubuntu 21.10 and verified this module is enabled

**Metadata**

* homepage URL: https://www.kernel.org/
* source URL: https://git.kernel.org/
* license: gpl2-only
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154233
