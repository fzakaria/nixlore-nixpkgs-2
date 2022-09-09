From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Fix cross compilation of derivations defined in NixOS via pkgs
Date: Fri, 09 Sep 2022 14:18:39 +0000
Message-ID: <190358.c1242033030@nixpkgs.nixlore.dev>
In-Reply-To: <190358@nixpkgs.nixlore.dev>
References: <190358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190358#issuecomment-1242033030
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following derivation fail to cross compile right now:

- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/hedgedoc.nix#L19
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/thanos.nix#L66
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/dgraph.nix#L9
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/redmine.nix#L29
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/influxdb.nix#L99
- ... and many more.

They get fixed automatically with this PR.
