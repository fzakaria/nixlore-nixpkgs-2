From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon with amdgpu-pro driver: xorg fails to start
Date: Fri, 08 Apr 2022 18:33:03 +0000
Message-ID: <167909.c1093187914@nixpkgs.nixlore.dev>
In-Reply-To: <167909@nixpkgs.nixlore.dev>
References: <167909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167909#issuecomment-1093187914
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>AMDGPU(0): [drm] Failed to open DRM device for pci:0000:03:00.0: No such file or directory

https://gist.github.com/davidak/fc9fcbc2b23c0b67a678443b79f30ded#file-amdgpu-pro-xorg-pantheon-crash-txt-L74

When i'm booted into NixOS stable i can confirm it is the right PCI BusID.

```
[root@gaming:~]# lspci
...
03:00.0 VGA compatible controller: Advanced Micro Devices, Inc. [AMD/ATI] Navi 23 [Radeon RX 6600/6600 XT/6600M] (rev c1)
```

So it's not the issue that is does not find the GPU or use the wrong (i have only 1, not even integrated).
