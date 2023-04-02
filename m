From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: 22.12 -> 23.03
Date: Sun, 02 Apr 2023 16:31:20 +0000
Message-ID: <224062.c1493385667@nixpkgs.nixlore.dev>
In-Reply-To: <224062@nixpkgs.nixlore.dev>
References: <224062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224062#issuecomment-1493385667
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the hash of the tree-sitter master branch to the `cargoLock.outputHashes` attribute and it works okay. For a git dependency you have to use the lock file directly and remove the cargo hash.

See my derivation for helix here: https://github.com/james-atkins/dotfiles/blob/3b4eb9a3851894e7023cede799170762ff9bf1f9/pkgs/helix/default.nix#L15
