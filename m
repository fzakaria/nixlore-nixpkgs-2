From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Thu, 17 Aug 2023 14:33:59 +0000
Message-ID: <249665.c1682397950@nixpkgs.nixlore.dev>
In-Reply-To: <249665@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#issuecomment-1682397950
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build '.#legacyPackages.x86_64-linux.pkgsCross.mingwW64._7zz'` seems to compile fine, not sure how to test functionality atm

x86_64-darwin seems to build now as well, still waiting on borg for the ARM build.
