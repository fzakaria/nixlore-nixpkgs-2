From: "arashsm79" <arashsm79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 535.54.03 -> 535.86.05
Date: Wed, 26 Jul 2023 19:24:38 +0000
Message-ID: <244181.c1652363692@nixpkgs.nixlore.dev>
In-Reply-To: <244181@nixpkgs.nixlore.dev>
References: <244181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244181#issuecomment-1652363692
X-GitHub-Login: arashsm79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixed the problem of Vulkan games freezing with `xid` error for me. See [this issue](https://forums.developer.nvidia.com/t/multiple-cuda-rtx-vulkan-application-crashing-with-xid-13-109-errors/235459/43?page=3) on Nvidia forums.

Is this eligible for being backported to 23.05?
