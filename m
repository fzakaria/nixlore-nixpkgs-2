From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-backgrounds: stable image paths
Date: Wed, 18 Aug 2021 03:45:59 +0000
Message-ID: <134509.c900789895@nixpkgs.nixlore.dev>
In-Reply-To: <134509@nixpkgs.nixlore.dev>
References: <134509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134509#issuecomment-900789895
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this?
```nix
    # Makes the database point to stable paths in /run/current-system/sw/share, which don't decay whenever this package's hash changes.
    # This assumes a nixos + gnome system, where this package is installed globally, and /share outputs are linked.
```
Also, would a option to enable/disable this patch be necessary? It's only relevant for nixos/gnome systems, but I don't imagine it matters for any other platform.
