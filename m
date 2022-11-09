From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lvm: replace boot.isContainer with services.lvm.enable
Date: Wed, 09 Nov 2022 22:47:08 +0000
Message-ID: <197925.c1309490778@nixpkgs.nixlore.dev>
In-Reply-To: <197925@nixpkgs.nixlore.dev>
References: <197925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197925#issuecomment-1309490778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `boot.isContainer` being deprecated?

Setting boot.isContainer implies all kinds of changes and there is currently no way to select half of them for nixos-wsl.

see https://github.com/nix-community/NixOS-WSL/pull/145 and https://github.com/nix-community/NixOS-WSL/issues/149
