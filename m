From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Tue, 23 May 2023 07:45:22 +0000
Message-ID: <232862.c1558716157@nixpkgs.nixlore.dev>
In-Reply-To: <232862@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#issuecomment-1558716157
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work! Some notes:
- I think it would be good to explicitly mention that the `host` config cannot be changed after running once, similar to matrix-synapse
- The package definition could also build the frontend assets with something similar to https://git.pixie.town/f0x/nixos/src/branch/main/nodes/cosmos/services/gotosocial/package.nix
