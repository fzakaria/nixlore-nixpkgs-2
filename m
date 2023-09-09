From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2-init: Change permission of /etc/nixos only if it exists
Date: Sat, 09 Sep 2023 03:56:45 +0000
Message-ID: <247153.c1712405421@nixpkgs.nixlore.dev>
In-Reply-To: <247153@nixpkgs.nixlore.dev>
References: <247153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247153#issuecomment-1712405421
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to cause problems on the installation media because /etc/nixos doesn't exist here: https://github.com/NixOS/nixpkgs/blob/24b3f82bc287b8b1c115cb5a590c0afc397a5244/nixos/modules/profiles/clone-config.nix#L102C3-L102C3

All PR should be doing is not set the permissions if the directory does not exist already
