From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-sidenote: 0.19.0.0 -> 0.20.0.0, remove broken
Date: Wed, 24 Feb 2021 14:43:38 +0000
Message-ID: <93421.c785124265@nixpkgs.nixlore.dev>
In-Reply-To: <93421@nixpkgs.nixlore.dev>
References: <93421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93421#issuecomment-785124265
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson All you need to do at this point is to revert the changes you made to `configuration-common.nix`, but leave the change to `configuration-hackage2nix.yaml ` intact. 

The version of pandoc-sidenote released on hackage is compatible with the version of pandoc in nixpkgs, so once it's not marked as broken anymore, it can at least be distributed to unstable.

Correct me if this is wrong, I'm relatively new to nix :)
