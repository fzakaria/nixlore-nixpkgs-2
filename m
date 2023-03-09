From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 17:31:54 +0000
Message-ID: <216246.c1462472382@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462472382
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe node2nix could be used to make dependencies local to this package?

The extension seems to have originally been packaged that way, then moved to the global `node-packages.nix` in https://github.com/NixOS/nixpkgs/commit/8318c36a4b1d40be930092787a8bb64e255f8620, which was a part of https://github.com/NixOS/nixpkgs/pull/77752
