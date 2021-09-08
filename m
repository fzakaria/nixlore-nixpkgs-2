From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Wed, 08 Sep 2021 06:59:36 +0000
Message-ID: <136224.c914972964@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-914972964
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the error you see?

I don't see any issue in any of the unstable channels (nixos-unstable, nixos-unstable-small, nixpkgs-unstable) with:
```
nix-build -I nixpkgs=https://nixos.org/channels/nixos-unstable/nixexprs.tar.xz '<nixpkgs/nixos>' -A vm --arg configuration '{ hardware.video.hidpi.enable = true; services.xserver.enable = true; services.xserver.dpi = 284; }'
```
