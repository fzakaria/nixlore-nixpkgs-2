From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Sun, 02 Oct 2022 13:09:08 +0000
Message-ID: <172660.c1264639923@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1264639923
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao could you consider pushing your patch?
It's been months since you opened https://github.com/NVIDIA/open-gpu-kernel-modules/issues/331, NVIDIA seems to have kept the issue stale, and your patch still works fine with latest version:
```console
[    3.960841] nvidia-modeset: Loading NVIDIA UNIX Open Kernel Mode Setting Driver for x86_64  515.76  Release Build  (nixbld@)  Tue Sep 27 21:32:41 UTC 2022
[    4.011925] [drm] [nvidia-drm] [GPU ID 0x00000100] Loading driver
[    5.970606] nvidia-uvm: Loaded the UVM driver, major device number 237.
[    5.995792] [drm] Initialized nvidia-drm 0.0.0 20160202 for 0000:01:00.0 on minor 
```
