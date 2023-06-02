From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Fri, 02 Jun 2023 09:39:00 +0000
Message-ID: <235454.r1456913477@nixpkgs.nixlore.dev>
In-Reply-To: <235454@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#pullrequestreview-1456913477
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Current commits are tested through:
`NIXPKGS_ALLOW_INSECURE=1 nix run .#vera --impure`
`NIXPLGS_ALLOW_INSECURE=1 nix run .#legacyPackages.aarch64-linux.vera --impure`
`nix run .#vera-epitech`
`nix run .#legacyPackages.aarch64-linux.vera-epitech`

All builds and run fine.
