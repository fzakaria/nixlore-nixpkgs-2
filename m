From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: rename nixos-rebuild to nixos-config
Date: Mon, 28 Jun 2021 14:08:42 +0000
Message-ID: <100578.c869717184@nixpkgs.nixlore.dev>
In-Reply-To: <100578@nixpkgs.nixlore.dev>
References: <100578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100578#issuecomment-869717184
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think listing and deleting previous generations should be part of the new `nixos` command line utility as well.

E.g. I currently use `alias nixos-env='sudo nix-env -p /nix/var/nix/profiles/system`, but I am sure this could be made much more convenient and informative to the average user.
