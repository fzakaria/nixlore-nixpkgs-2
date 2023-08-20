From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid module needs ashmem
Date: Sun, 20 Aug 2023 20:46:07 +0000
Message-ID: <250302.c1685393892@nixpkgs.nixlore.dev>
In-Reply-To: <250302@nixpkgs.nixlore.dev>
References: <250302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250302#issuecomment-1685393892
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vs49688 The problem goes a bit beyond `nixos-apple-silicon`'s kernel. `ashmem` was dropped in kernel 5.18 and yet the Waydroid module mentions this but nobody has changed it.

https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/virtualisation/waydroid.nix#L37
