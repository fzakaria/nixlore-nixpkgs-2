From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:07:00 +0000
Message-ID: <216246.c1462329253@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462329253
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I should open a new PR just for node-packages? I think that would fail to pick up the new rust-analyzer dependency because `pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json` won't include the new dependency yet. On the other hand, I can't update the rust-analyzer plugin without updating `node-packages.nix` because then the build will fail due to a missing dependency (the current situation).

As far as I understand, the `node-packages.nix` update needs to happen at the same time as the `rust-analyzer` vscode plugin update. Once the node package update finishes, I'll rebase it into PR again if that's fine.
