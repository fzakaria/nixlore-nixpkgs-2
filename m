From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: tailwindcss cli
Date: Tue, 14 Dec 2021 11:50:31 +0000
Message-ID: <149333.c993462902@nixpkgs.nixlore.dev>
In-Reply-To: <149333@nixpkgs.nixlore.dev>
References: <149333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149333#issuecomment-993462902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think search.nixos.org indexes all packages in `nodePackages` because we don't build all packages in nodePackages.
To make it show up in nixos-search, we need an alias in `all-packages.nix`. Something like:

```nix
tailwindcss = nodePackages.tailwindcss;
```
