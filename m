From: "petitengineer" <petitengineer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find dual-function-keys package
Date: Fri, 23 Sep 2022 00:04:08 +0000
Message-ID: <192487.c1255672412@nixpkgs.nixlore.dev>
In-Reply-To: <192487@nixpkgs.nixlore.dev>
References: <192487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192487#issuecomment-1255672412
X-GitHub-Login: petitengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, weird. I thought that all packages would show up on https://search.nixos.org/, but a search for "dual-function-keys" yields "no packages found". Moreover, nix-env won't resolve "nix-env -iA nixpkgs.dual-function-keys", but it _will_ resolve "nix-env -iA nixpkgs.interception-tools-plugins.dual-function-keys". The only way I was able to figure out how to install the package was by looking at https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/top-level/all-packages.nix . So I guess I should open an issue at https://github.com/NixOS/nixos-search/issues ?
