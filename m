From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: fix qemu build failure
Date: Tue, 23 May 2023 00:47:20 +0000
Message-ID: <233517.c1558285190@nixpkgs.nixlore.dev>
In-Reply-To: <233517@nixpkgs.nixlore.dev>
References: <233517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233517#issuecomment-1558285190
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual seems to be broken on master. Even AWS images fail to build. This patch applied on top of 7084250df3d7f9735087d3234407f3c1fc2400e3 from yesterday works fine.

Edit(@bobby285271): Hi, manual should be fixed by 44b98d80ea6a56ccc1838aa0ac9e891de9130913, I re-triggered the CI and it should be passing now.
