From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.ruby-terminfo: 0.1.1 -> 0.2
Date: Sat, 02 Jul 2022 21:24:58 +0000
Message-ID: <179928.c1172963136@nixpkgs.nixlore.dev>
In-Reply-To: <179928@nixpkgs.nixlore.dev>
References: <179928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179928#issuecomment-1172963136
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/top-level/ruby-packages.nix` is generated automatically from [`update-ruby-packages`](https://github.com/NixOS/nixpkgs/blob/02195f3fe30e191e18f4adab276d4016bdff65f7/maintainers/scripts/update-ruby-packages), so it will be overwritten the next time the gems are updated.
You need to add the fix as patch to `gem-config/default.nix` e.g.
https://github.com/NixOS/nixpkgs/blob/02195f3fe30e191e18f4adab276d4016bdff65f7/pkgs/development/ruby-modules/gem-config/default.nix#L142-L146
