From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Use npmConfig and fetchNpmDeps
Date: Fri, 05 May 2023 00:46:53 +0000
Message-ID: <229953.c1535564497@nixpkgs.nixlore.dev>
In-Reply-To: <229953@nixpkgs.nixlore.dev>
References: <229953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229953#issuecomment-1535564497
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Awesome. The update script will need to be updated as well.

That should be fairly simple. This change is pure gold.

```
 pkgs/servers/misc/navidrome/default.nix             |    23 +-
 pkgs/servers/misc/navidrome/ui/default.nix          |    27 -
 pkgs/servers/misc/navidrome/ui/node-composition.nix |    17 -
 pkgs/servers/misc/navidrome/ui/node-env.nix         |   686 ------
 pkgs/servers/misc/navidrome/ui/node-packages.nix    | 15094 -------------------------------------------------------------------------------------------------------------------------------
 pkgs/servers/misc/navidrome/update.nix              |    28 -
 6 files changed, 18 insertions(+), 15857 deletions(-)
```
