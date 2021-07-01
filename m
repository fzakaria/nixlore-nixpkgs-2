From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add NixOS option to set PLASMA_USE_QT_SCALING
Date: Thu, 01 Jul 2021 05:06:06 +0000
Message-ID: <105943.c871923026@nixpkgs.nixlore.dev>
In-Reply-To: <105943@nixpkgs.nixlore.dev>
References: <105943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105943#issuecomment-871923026
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, i'd like to try and get this working, as a first issue :), seems within my grasp and i'd love to start contributing.
> 
> Just to make sure, this variable being unset has the exact same effect of it being set to 0, right? So i can safely make the NixOS option `false` (which would be the default?) explicitly set it to zero without changing current behaviour?

https://github.com/NixOS/nixpkgs/blob/3a8d7958a610cd3fec3a6f424480f91a1b259185/nixos/modules/config/xdg/portal.nix#L33
https://github.com/NixOS/nixpkgs/blob/3a8d7958a610cd3fec3a6f424480f91a1b259185/nixos/modules/config/xdg/portal.nix#L66
