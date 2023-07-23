From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doesn't boot with root on nvme on aarch64
Date: Sun, 23 Jul 2023 17:16:16 +0000
Message-ID: <199552.c1646895485@nixpkgs.nixlore.dev>
In-Reply-To: <199552@nixpkgs.nixlore.dev>
References: <199552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199552#issuecomment-1646895485
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after getting some help from `nixos arm` matrix channel, my device required `nvme phy_rockchip_pcie pcie_rockchip_host` in `initrd`, after adding them it all worked. The key part were `phy_rockchip_pcie`.
