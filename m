From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pytorch with vulkan support
Date: Fri, 21 Apr 2023 01:57:12 +0000
Message-ID: <226998.c1517148205@nixpkgs.nixlore.dev>
In-Reply-To: <226998@nixpkgs.nixlore.dev>
References: <226998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226998#issuecomment-1517148205
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yep the 6600 XT isn't officially supported on ROCm, it targets gfx1032: https://github.com/RadeonOpenCompute/ROCm/blob/develop/docs/release/gpu_os_support.md

It looks like some people were able to get it working though by setting `HSA_OVERRIDE_GFX_VERSION=10.3.0`: https://github.com/RadeonOpenCompute/ROCm/issues/1756#issuecomment-1160386571
