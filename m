From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Thu, 29 Sep 2022 20:07:37 +0000
Message-ID: <192667.c1262758264@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1262758264
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had a bit of trouble understanding your concern, but I believe you're trying to say that the `nix.settings` are somewhat optional in this module, since they only affect GC relating to nix-direnv. And if we don't need to set `nix.settings`, the module can be entirely user-level, like a home-manager module (of which there already is one [here](https://github.com/nix-community/home-manager/blob/master/modules/programs/direnv.nix)).

This is exactly it.

There are already about 5 ways to install nix-direnv.
This adds a 6th that must additionally be supported.
We already spend quite a bit of debugging time figuring out what version of nix-direnv someone has and how it was installed (as each installation procedure has different pitfalls), and this will (maybe) make this just a bit harder.
