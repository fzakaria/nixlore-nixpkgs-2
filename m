From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting versions of nixos-container
Date: Thu, 04 Aug 2022 11:32:13 +0000
Message-ID: <185126.c1205133058@nixpkgs.nixlore.dev>
In-Reply-To: <185126@nixpkgs.nixlore.dev>
References: <185126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185126#issuecomment-1205133058
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `configurationDirectory` of `nixos-container` gets overwritten [here](https://github.com/NixOS/nixpkgs/blob/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/virtualisation/nixos-containers.nix#L868-L872). Perhaps that's not being properly propagated to the call to `nixos-container` [here](https://github.com/NixOS/nixpkgs/blob/6b13dd0e9e7e0097bf796394386f0e88c33b172e/nixos/modules/virtualisation/nixos-containers.nix#L251)?
