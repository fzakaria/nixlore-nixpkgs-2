From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT from nixos-unstable fails to build on aarch64-linux (Nix-on-Droid)
Date: Sat, 19 Sep 2020 15:11:16 +0000
Message-ID: <94993.c695243330@nixpkgs.nixlore.dev>
In-Reply-To: <94993@nixpkgs.nixlore.dev>
References: <94993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94993#issuecomment-695243330
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it installed from the nixos-unstable binary cache on Aug 31st, and it works.
The abscence of binary substitution before may result from Hydra's timeout, and the failure to build locally may be the problem of nix-on-droid itself, as the package `hello` cannot be built without the binary cache. ([nix-on-droid issue 80](https://github.com/t184256/nix-on-droid/issues/80))
