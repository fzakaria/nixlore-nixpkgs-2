From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.2 -> 1.0.1
Date: Wed, 15 Dec 2021 11:09:27 +0000
Message-ID: <150807.c994685076@nixpkgs.nixlore.dev>
In-Reply-To: <150807@nixpkgs.nixlore.dev>
References: <150807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150807#issuecomment-994685076
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Jörg.

> Btw you can also use [nix-update](https://github.com/Mic92/nix-update/) to automatically update the checksum

Sound like a solution. Definitely will check it out next time.

> If you have a lot of derivation to build, you might be on a branch not build by hydra yet?

That shouldn't be true. I've checked status.nixos.org and took commit `8b4ef37d967d` from `nixos-unstable-small`.
I think it has something due to, that I'm not on NixOS, that I have to use Windows WSL / Alpine / Nix 2.5.
Probably the missing systemd is the key point, but I'm not sure.

Thanks anyway. For all you do.
