From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer doesn't update nixpkgs flake input correctly
Date: Sat, 04 Mar 2023 11:31:37 +0000
Message-ID: <204292.c1454708055@nixpkgs.nixlore.dev>
In-Reply-To: <204292@nixpkgs.nixlore.dev>
References: <204292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204292#issuecomment-1454708055
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot comment on none nixos setup, but can we make `nix.registry.nixpkgs.flake = inputs.nixpkgs` default on flaked based nixos system? That'd almost be the expected behavior of people want. I've seen so many people confuesd why `nix shell nixpkgs#hello` gets a different version then their system flake and then ended up adding `nix.registry.nixpkgs.flake = inputs.nixpkgs` manually by themselves.
