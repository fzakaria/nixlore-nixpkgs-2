From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_11: 2.11.0 -> 2.11.1
Date: Thu, 01 Dec 2022 08:38:54 +0000
Message-ID: <203818.c1333403274@nixpkgs.nixlore.dev>
In-Reply-To: <203818@nixpkgs.nixlore.dev>
References: <203818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203818#issuecomment-1333403274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding a comment around the `stable = self.nix_2_11;` line about updating `nixos/modules/installer/tools/nix-fallback-paths.nix`?  It seems easy to forget and I don't even remember how to get the paths.

EDIT: pinged `meta.maintainers`, too.
