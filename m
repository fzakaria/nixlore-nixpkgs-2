From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix `lsp_2_1_0_0` and `hls-plugin-api` on `haskell-updates`
Date: Sat, 19 Aug 2023 16:02:15 +0000
Message-ID: <250095.c1685034896@nixpkgs.nixlore.dev>
In-Reply-To: <250095@nixpkgs.nixlore.dev>
References: <250095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250095#issuecomment-1685034896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you've edited a generated file.
I think it should be possible to generate this change by adding to `extra-packages` in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml`.
Otherwise, you'd need to add overrides in one of the `configuration-*.nix` files.
