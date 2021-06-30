From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: build system using local nix store first
Date: Wed, 30 Jun 2021 17:37:45 +0000
Message-ID: <128698.c871600681@nixpkgs.nixlore.dev>
In-Reply-To: <128698@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698#issuecomment-871600681
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The installation images will use overlayfs for the local /nix/store. I mentioned it #126141 (comment)

Ok, my train of thought was completely incorrect. I guess what I'm proposing is to copy all of `/nix/store` to `/mnt/nix/store` and then bindmount `/mnt/nix` to `/nix`. This would remove any need for a tmpfs nix store.
