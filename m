From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Wed, 13 Oct 2021 20:13:12 +0000
Message-ID: <135966.c942683582@nixpkgs.nixlore.dev>
In-Reply-To: <135966@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#issuecomment-942683582
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Initial version should be mostly done now but checks are failing :(~~

Probably fixed.

`nix-build pkgs/top-level/release.nix -A tarball.nixpkgs-basic-release-checks --arg supportedSystems '[ "aarch64-darwin" "aarch64-linux" "x86_64-linux" "x86_64-darwin"  ]'`

Also the deprecation needs to be discussed. Is it fine and if it is should I keep issuing the warning?
