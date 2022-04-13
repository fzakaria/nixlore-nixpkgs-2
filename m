From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:49:19 +0000
Message-ID: <161788.c1097495637@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097495637
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>first it installs a completely empty version of NixOS (what you see as generation 1). Then calamares does its thing setting stuff up. Then we change the configuration.nix and rebuilt with all

that sounds too complicated. you should just follow the usual install process: run `nixos-generate-config --root /mnt` for hardware config, then change `configuration.nix`, then `nixos-install`. no garbage collect needed

https://nixos.org/manual/nixos/stable/index.html#sec-installation-installing

Is there a reason you did not do it this way?
