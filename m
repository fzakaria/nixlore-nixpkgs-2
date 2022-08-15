From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Mon, 15 Aug 2022 22:48:37 +0000
Message-ID: <186834.r1073316031@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#pullrequestreview-1073316031
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- `linuxKernel.packages.linux_5_19.nvidia_x11` builds `nvidia-x11-515.65.01-5.19`;
- `linuxKernel.packages.linux_5_19.nvidia_x11_beta` re-uses `nvidia-x11-515.65.01-5.19`;
- `linuxKernel.packages.linux_5_19.nvidia_x11_production` re-uses `nvidia-x11-515.65.01-5.19`;
- `linuxKernel.packages.linux_5_19.nvidia_x11_vulkan_beta` evaluates to the `nvidia-x11-470.62.13-5.19`, which is marked as broken;
- Changing the beta version to a fake `515.90.04`, with random sha256, makes `linuxKernel.packages.linux_5_19.nvidia_x11_beta` try to build it.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
