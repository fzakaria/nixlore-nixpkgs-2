From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2021.Q1.6 -> 2021.Q2.2
Date: Fri, 30 Apr 2021 12:31:50 +0000
Message-ID: <121010.c830061598@nixpkgs.nixlore.dev>
In-Reply-To: <121010@nixpkgs.nixlore.dev>
References: <121010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121010#issuecomment-830061598
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2021.Q2.2 was published: https://github.com/GPUOpen-Drivers/AMDVLK/releases/tag/v-2021.Q2.2
> Starting with 2021.Q2.1, the ‘AMD switchable graphics layer’ is enabled. That means adding the `amdvlk` package to `hardware.opengl.extraPackages` will now hide radv from applications, so amdvlk should be used by default.
> This behavior can be changed by setting `AMD_VULKAN_ICD=RADV` (this will hide amdvlk) or `VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json` (this will only show radv and not load others like lavapipe).

Would it be worthwhile to mention this in the Vulkan -> AMD section of the manual?
