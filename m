From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typo on word environment
Date: Mon, 27 Jul 2020 12:15:56 +0000
Message-ID: <93963.rc460847314@nixpkgs.nixlore.dev>
In-Reply-To: <93963@nixpkgs.nixlore.dev>
References: <93963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93963#discussion_r460847314
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -247824,7 +247824,7 @@ self: {
>           base bytestring cabal-test-bin hspec hspec-test-sandbox process
>           shakespeare test-sandbox text unix
>         ];
> -       description = "Lightweight development enviroments using test-sandbox";
> +       description = "Lightweight development environments using test-sandbox";

This file is automatically updated from Haskell packages on http://hackage.haskell.org/.  Even if you update this, it will just get overwritten on the next automatic update.
