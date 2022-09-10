From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Sat, 10 Sep 2022 09:53:01 +0000
Message-ID: <189186.c1242688433@nixpkgs.nixlore.dev>
In-Reply-To: <189186@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#issuecomment-1242688433
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onny when will I be able to run `nix-shell -p atmos` for example? Does it take a while to get into the 22.05 repo channel?

Currently it is only available in unstable channel. We could backport it or wait for 21.11 release.

But you can run it from unstable anytime
```
nix run github:NixOS/nixpkgs#atmos
```
