From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `pkgs.config` instead of `config.nixpkgs.config`
Date: Wed, 04 Oct 2023 22:31:23 +0000
Message-ID: <258447.c1747737445@nixpkgs.nixlore.dev>
In-Reply-To: <258447@nixpkgs.nixlore.dev>
References: <258447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258447#issuecomment-1747737445
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break my flake checks with `pkgs.nixosTest`. Here I define [them](https://github.com/rhoriguchi/nixos-setup/blob/a55f2008f9880373c45a366ad2a29ef174d4cf8a/checks/default.nix) and here's a [test](https://github.com/rhoriguchi/nixos-setup/blob/a55f2008f9880373c45a366ad2a29ef174d4cf8a/checks/adguardhome.nix)
