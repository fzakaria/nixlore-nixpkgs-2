From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 17:19:26 +0000
Message-ID: <216246.c1462450158@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462450158
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far, I've been using the extension's `update.sh` script, which always updates `node-packages.nix` (either via `sed` directly or via `node2nix` if the dependencies changed). Maybe that script should be adjusted as well if the workflow of packaging the extension should change, but I don't know enough to do that.

The more I look into this, the less I understand it. I don't know whether the update script does the right thing or is horribly outdated.
