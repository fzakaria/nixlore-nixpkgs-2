From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 16:44:19 +0000
Message-ID: <232862.c1559807813@nixpkgs.nixlore.dev>
In-Reply-To: <232862@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#issuecomment-1559807813
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I think it would be good to explicitly mention that the `host` config cannot be changed after running once, similar to matrix-synapse

Added a note and an assertion, thanks!



> * The package definition could also build the frontend assets with something similar to https://git.pixie.town/f0x/nixos/src/branch/main/nodes/cosmos/services/gotosocial/package.nix

That would be very ugly, I think it's better to wait for https://github.com/NixOS/nixpkgs/pull/210814 to be merged first.
