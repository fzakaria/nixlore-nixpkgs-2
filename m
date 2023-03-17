From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.kalebpace.balena-vscode: init at 0.1.3
Date: Fri, 17 Mar 2023 23:54:51 +0000
Message-ID: <221727.c1474526179@nixpkgs.nixlore.dev>
In-Reply-To: <221727@nixpkgs.nixlore.dev>
References: <221727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221727#issuecomment-1474526179
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: undefined variable 'kalebpace'

You have to add yourself to maintainers file:
https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

Commit message:
  - `maintainers: add kalebpace as maintainer`

Also, certify to build this package on every change:
> nix build .#vscode-extensions.kalebpace.balena-vscode

Or run:
  - nix-shell -p nixpkgs-review
  - nixpkgs-review pr 221727
