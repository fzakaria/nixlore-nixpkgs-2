From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Tue, 14 Dec 2021 14:46:29 +0000
Message-ID: <149333.c993615319@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-993615319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure about this? If I take for example `leetcode-cli`, it does not exist in `all-packages.nix` while it appears in [search.nixos.org](https://search.nixos.org).
> 
> And there are many other examples of packages that I can find in [search.nixos.org](https://search.nixos.org) belonging to `pkgs/development/node-packages/node-packages.json` and not to `all-packages.nix`.

looks like the import in nixos-search is broken: https://github.com/NixOS/nixos-search/runs/4521001235?check_suite_focus=true

Tracked here: https://github.com/NixOS/nixos-search/issues/389
