From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroic: specify electron version to match upstream
Date: Mon, 18 Sep 2023 02:40:31 +0000
Message-ID: <254075.c1722681253@nixpkgs.nixlore.dev>
In-Reply-To: <254075@nixpkgs.nixlore.dev>
References: <254075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254075#issuecomment-1722681253
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I think in the future I think it's best to have explicit dependency versions like this inside the `./default.nix`

1. it's impossible to view `all-packages.nix` on github due to it's size.
2. `all-packages.nix` will be deprecated in a future version of nixpkgs due to [RFC#0140](https://github.com/NixOS/rfcs/pull/140)
