From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_390.147_=E2=86=92_390.151,_470.10?= =?utf-8?q?3.01_=E2=86=92_470.129.06,_510.68.02_=E2=86=92_515.48.07?=
Date: Wed, 01 Jun 2022 07:53:32 +0000
Message-ID: <173859.c1143240502@nixpkgs.nixlore.dev>
In-Reply-To: <173859@nixpkgs.nixlore.dev>
References: <173859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173859#issuecomment-1143240502
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release highlights since 515.43.04:

- Improved performance of GLX and Vulkan applications running in gamescope.
- Added a “kernelopen” feature tag to the supported-gpus.json file, to indicate which GPUs are compatible with open-gpu-kernel-modules.
- Improved Vulkan swapchain creation failure reporting. Applications can use the VK_EXT_debug_utils extension to receive additional information when an error was encountered in vkCreateSwapchainKHR().
- Added a new configuration option for NVIDIA NGX to allow disabling the DSO signature check. See the “NGX” chapter of the README for more information.
- Fixed an issue where HDMI audio output was not working in some cases, especially with high display refresh rates (120Hz, 100Hz, etc.) using Fixed Rate Link (FRL) transmission mode.
