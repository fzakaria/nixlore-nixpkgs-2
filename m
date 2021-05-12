From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Wed, 12 May 2021 07:45:54 +0000
Message-ID: <121925.c839544775@nixpkgs.nixlore.dev>
In-Reply-To: <121925@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#issuecomment-839544775
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `rxvt-unicode` and `alacritty` are either broken or too expensive to build on aarch64. I have to mask `extraPackages` in a hardware module because the drivers there only support wayland and the system is unbuildable with those two dependencies.

https://github.com/nix-community/hardware-mnt-reform/blob/241e8c22d994007204de709e58e0c836ae1ec868/flake.nix#L86
