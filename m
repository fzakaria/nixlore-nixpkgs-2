From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus: 1.5.24 -> 1.5.26
Date: Mon, 14 Mar 2022 14:25:09 +0000
Message-ID: <164105.c1066858366@nixpkgs.nixlore.dev>
In-Reply-To: <164105@nixpkgs.nixlore.dev>
References: <164105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164105#issuecomment-1066858366
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would put it to `nixos/modules/programs/environment.nix` as well.

Currently we are also getting it from https://github.com/NixOS/nixpkgs/blob/aee602ac0ee907c7b7d0a15c815b29d098a0bbd7/nixos/modules/config/system-path.nix#L152 but that will ideally change.
