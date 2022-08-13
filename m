From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nixOS from a `flake.nix` without a `configuration.nix`
Date: Sat, 13 Aug 2022 05:35:05 +0000
Message-ID: <186283.c1213745360@nixpkgs.nixlore.dev>
In-Reply-To: <186283@nixpkgs.nixlore.dev>
References: <186283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186283#issuecomment-1213745360
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RyanGibb Set your [copySystemConfiguration](https://github.com/RyanGibb/nixos/blob/1b95798d1e9684ce69503af88782cb291a2150f0/modules/common/default.nix#L154) to false ([more info](https://search.nixos.org/options?channel=22.05&show=system.copySystemConfiguration&from=0&size=50&sort=relevance&type=packages&query=copySystemConfiguration)), and you should be good to go. :)
