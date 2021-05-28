From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable PCIE_ROCKCHIP_EP
Date: Fri, 28 May 2021 13:08:55 +0000
Message-ID: <124450.c850407160@nixpkgs.nixlore.dev>
In-Reply-To: <124450@nixpkgs.nixlore.dev>
References: <124450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124450#issuecomment-850407160
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According yo my research in https://github.com/NixOS/nixos-hardware/pull/259 the necessary flags are:
```
PHY_ROCKCHIP_PCIE y
PCIE_ROCKCHIP_HOST y
```
