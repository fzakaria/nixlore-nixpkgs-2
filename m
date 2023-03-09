From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:15:36 +0000
Message-ID: <216246.c1462344255@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462344255
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't, unless I'm missing something.

I could maybe update `node-packages.nix` by overwriting `rust-analyzer`'s `package.json` without committing that change, but that runs the risk of any new node packages being removed again by another update by another person before this PR is merged again.

In previous rust-analyzer extension PRs, `node-packages.nix` was updated in the same PR.
