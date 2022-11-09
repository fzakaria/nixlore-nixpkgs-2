From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: replace boot.isContainer with boot.kernel.enable
Date: Wed, 09 Nov 2022 22:44:50 +0000
Message-ID: <197917.c1309488215@nixpkgs.nixlore.dev>
In-Reply-To: <197917@nixpkgs.nixlore.dev>
References: <197917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197917#issuecomment-1309488215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There might be more places where `!config.boot.isContainer` should be replaced with `config.boot.kernel.enable`.

Do you have some in mind? I think I got all of them that are relevant for my usecase.

> Can't really say without knowing what use case you have in mind.

NixOS-WSL, see https://github.com/nix-community/NixOS-WSL/blob/a4bbcf329a98a7faf79d10370278f87e836e1d7c/modules/wsl-distro.nix#L102-L105
