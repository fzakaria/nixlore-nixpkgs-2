From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.rider: 2021.2.2 -> 2021.3.3
Date: Fri, 04 Mar 2022 22:22:35 +0000
Message-ID: <162821.c1059575284@nixpkgs.nixlore.dev>
In-Reply-To: <162821@nixpkgs.nixlore.dev>
References: <162821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162821#issuecomment-1059575284
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rider 2021.3.3 has already been merged into master:
https://github.com/NixOS/nixpkgs/commit/94cd939c4928fffb552742f82a28c38bc3e6d9e9#diff-92872f639568a7606b70ab0cf6f7b2d80aaa64215c6843ac65dd4ef80bf1a510R372

It'a also available in the unstable channel:
https://search.nixos.org/packages?channel=unstable&query=jetbrains.rider

Regarding the update script: it's called `update.pl` and is located in the same directory as the nix expression for the `jetbrains` package set. It's a perl script, but uses `nix-shell` for all its dependencies and is executable
