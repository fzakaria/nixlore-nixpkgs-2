From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:20:55 +0000
Message-ID: <216246.c1462352904@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462352904
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the [history](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/node-packages/node-packages.nix), `node-packages.nix` seems to commonly be updated along with other applications, usually in the same commit.

Though looking through those commits, sometimes packages are added manually to node-packages.json. Maybe that's what I should do in this case? `node-packages`' `generate.sh` previously picked up on the new `rust-analyzer` dependency without me touching that file though, and most of rust-analyzer's dependencies are not in `node-packages.json`.
