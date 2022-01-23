From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add options to punch-through non-symmetric NATs
Date: Sun, 23 Jan 2022 23:18:45 +0000
Message-ID: <128014.c1019589339@nixpkgs.nixlore.dev>
In-Reply-To: <128014@nixpkgs.nixlore.dev>
References: <128014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128014#issuecomment-1019589339
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann, this PR adds:
- the `peersAnnouncing` option to `interfaceOpts` which is used in an `attrsOf`: `type = with types; attrsOf (submodule interfaceOpts);`
- and the `endpointsUpdater` option to `peerOpts` which is used in a `listOf`: `type = with types; listOf (submodule peerOpts);`

Do you know if I can "move this into its own repo", without copying/replacing the whole `wireguard.nix`?
