From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Wed, 25 Nov 2020 17:57:55 +0000
Message-ID: <104885.c733861561@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-733861561
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please also provide the "GpuMemoryBuffers Status" output from chrome://gpu/ (screenshot or text)?

Here's the output I get under `GpuMemoryBuffers Status`:
| Pixel Format | Status
-- | --
R_8 | CAMERA_AND_CPU_READ_WRITE, SCANOUT_CPU_READ_WRITE
R_16 | Software only
RG_88 | Software only
BGR_565 | GPU_READ
RGBA_4444 | Software only
RGBX_8888 | GPU_READ, SCANOUT, SCANOUT_CPU_READ_WRITE
RGBA_8888 | GPU_READ, SCANOUT, SCANOUT_CPU_READ_WRITE
BGRX_8888 | GPU_READ, SCANOUT, SCANOUT_CPU_READ_WRITE
BGRA_1010102 | SCANOUT, SCANOUT_CPU_READ_WRITE
RGBA_1010102 | SCANOUT, SCANOUT_CPU_READ_WRITE
BGRA_8888 | GPU_READ, SCANOUT, SCANOUT_CPU_READ_WRITE
RGBA_F16 | Software only
YVU_420 | GPU_READ, SCANOUT_VEA_READ_CAMERA_AND_CPU_READ_WRITE
YUV_420_BIPLANAR | SCANOUT_CAMERA_READ_WRITE, SCANOUT_CPU_READ_WRITE, SCANOUT_VEA_READ_CAMERA_AND_CPU_READ_WRITE
P010 | Software only
