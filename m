From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 03 May 2022 19:35:18 +0000
Message-ID: <160733.c1116486801@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1116486801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renaming the `streamly_0_8_1_1` attribute to `streamly` broke some nix-env command because it was still used in `configuration-darwin.nix`
https://github.com/Mic92/nix-index-database/runs/6244309208?check_suite_focus=true

fix in https://github.com/NixOS/nixpkgs/pull/171438
