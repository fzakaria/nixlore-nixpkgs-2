From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Mon, 12 Jun 2023 21:27:15 +0000
Message-ID: <234948.c1588130950@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1588130950
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was it! I have only recently switched to running home-manager as a NixOS module, so I expected the `nixos-rebuild switch --upgrade` to refresh all root's nix channels, not just nixos-unstable. running `nix-channels --update` as root fixed the issue.
