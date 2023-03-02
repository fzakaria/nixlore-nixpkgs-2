From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: `zramSwap` not working with `qemu-vm`
Date: Thu, 02 Mar 2023 15:16:41 +0000
Message-ID: <192080.c1452039975@nixpkgs.nixlore.dev>
In-Reply-To: <192080@nixpkgs.nixlore.dev>
References: <192080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192080#issuecomment-1452039975
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zram.nix has been changed a lot and doesn't use swapDevices anymore so i suspect this isn't needed anymore
