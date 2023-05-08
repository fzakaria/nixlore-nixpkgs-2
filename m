From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.test-sandbox-compose: fix typo
Date: Mon, 08 May 2023 22:53:44 +0000
Message-ID: <230726.c1539163449@nixpkgs.nixlore.dev>
In-Reply-To: <230726@nixpkgs.nixlore.dev>
References: <230726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230726#issuecomment-1539163449
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fetsorn @wegank 

The file `pkgs/development/haskell-modules/hackage-packages.nix` is automatically updated from Hackage, so it should not be modified manually.

The changes in the following PRs will all be reverted next time we update the Haskell package set (which happens about once every two weeks):

- https://github.com/NixOS/nixpkgs/pull/230725
- this PR
- https://github.com/NixOS/nixpkgs/pull/230724
- https://github.com/NixOS/nixpkgs/pull/230723
- https://github.com/NixOS/nixpkgs/pull/230722
- https://github.com/NixOS/nixpkgs/pull/230721
