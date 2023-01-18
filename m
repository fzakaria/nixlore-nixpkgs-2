From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk: Failed to CreateInstance in ICD 0. Skipping ICD.
Date: Wed, 18 Jan 2023 15:32:58 +0000
Message-ID: <211408.c1387261991@nixpkgs.nixlore.dev>
In-Reply-To: <211408@nixpkgs.nixlore.dev>
References: <211408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211408#issuecomment-1387261991
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
I’m on nixos-unstable, but using amdvlk from the 22.11 channel works fine for me.
Can you try a few things?
1. Can you post the output of `vulkaninfo --summary` for radv? (It shows things like layers and the gpu)
2. Can you try with `DISABLE_LAYER_AMD_SWITCHABLE_GRAPHICS_1=1` in your environment? This disables the switchable graphics layer.
3. If that doesn’t work, can you upload a log of running vulkaninfo with `LD_DEBUG=libs` please?
