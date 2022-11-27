From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wavebox: does not build
Date: Sun, 27 Nov 2022 13:59:53 +0000
Message-ID: <203120.c1328253004@nixpkgs.nixlore.dev>
In-Reply-To: <203120@nixpkgs.nixlore.dev>
References: <203120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203120#issuecomment-1328253004
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check where the executable ended up: `/nix/store/gap1yg8c77xqx7dmvg4yv3m7ykyqrrr8-wavebox-10.107.16/opt/wavebox/Wavebox` no longer exists. You want to set some extra nix options to keep failed builds: https://github.com/nix-community/nix-direnv#via-configurationnix-in-nixos `keep-outputs` and `keep-derivation`
