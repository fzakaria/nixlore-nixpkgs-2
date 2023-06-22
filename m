From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 525.116.04 -> 535.54.03
Date: Thu, 22 Jun 2023 16:17:48 +0000
Message-ID: <237818.c1602959727@nixpkgs.nixlore.dev>
In-Reply-To: <237818@nixpkgs.nixlore.dev>
References: <237818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237818#issuecomment-1602959727
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update introduces a [huge regression which makes a large set of monitors flicker relentlessly](https://github.com/NVIDIA/open-gpu-kernel-modules/issues/511) on both Windows and Linux. 

I would recommend a revert to the previous version until this has been fixed by the Nvidia team.
