From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/flake/source-info: new module
Date: Fri, 01 Jul 2022 13:43:57 +0000
Message-ID: <179772.c1172365360@nixpkgs.nixlore.dev>
In-Reply-To: <179772@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772#issuecomment-1172365360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> host1 = nixpkgs.lib.nixosSystem {
>         system = ...;

Plug: `system` [shouldn't](https://github.com/NixOS/nixpkgs/pull/177012) be necessary when specified in a module or in `hardware-configuration.nix` ([merged](https://github.com/NixOS/nixpkgs/pull/177672)).
