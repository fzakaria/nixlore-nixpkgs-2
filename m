From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: fix qemu build failure
Date: Tue, 23 May 2023 13:05:13 +0000
Message-ID: <233517.c1559294582@nixpkgs.nixlore.dev>
In-Reply-To: <233517@nixpkgs.nixlore.dev>
References: <233517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233517#issuecomment-1559294582
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No tests, but we have this hydra job
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.proxmoxImage.x86_64-linux

and the image itself can be manually built with `nix-build ./nixos/release.nix -A proxmoxImage`
