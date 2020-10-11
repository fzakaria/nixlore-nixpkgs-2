From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Sun, 11 Oct 2020 03:17:51 +0000
Message-ID: <99648.c706643365@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706643365
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've thought to seed the configuration.nix from nixos-generate-config with the config for the desktop environment https://github.com/NixOS/nixpkgs/pull/100199. Probably should add that to requirements that the generated hardware and configuration.nix are all build-able and match the ISO environment as close as possible so the user can reproduce it easily.
