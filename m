From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins: add sdkman-for-fish
Date: Tue, 25 Apr 2023 05:48:50 +0000
Message-ID: <227125.c1521185599@nixpkgs.nixlore.dev>
In-Reply-To: <227125@nixpkgs.nixlore.dev>
References: <227125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227125#issuecomment-1521185599
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

I think it is easy to use wrapFish.
https://github.com/NixOS/nixpkgs/blob/master/doc/builders/packages/fish.section.md

Or if you manage home.nix with flakes, you can try nixpkgs url to this local directory, or `-I nixpkgs=${path}` for nix-shell.
