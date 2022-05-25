From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Wed, 25 May 2022 19:36:06 +0000
Message-ID: <153275.c1137773359@nixpkgs.nixlore.dev>
In-Reply-To: <153275@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#issuecomment-1137773359
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still need to modify [`services.xserver.gdk-pixbuf.modulePackages`](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/nixos/modules/services/x11/gdk-pixbuf.nix) module, as it no longer needs to generate an amalgamated loaders.cache, and add tests for it.
