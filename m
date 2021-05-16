From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Sun, 16 May 2021 06:56:44 +0000
Message-ID: <122705.c841778055@nixpkgs.nixlore.dev>
In-Reply-To: <122705@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#issuecomment-841778055
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn @rvl As the primary maintainer of taffybar (who is also a nix and nixos user) I'd prefer it if I was consulted before things like this were done in nixpkgs. I have merged @rvl 's change to gtk-sni-tray, and bumped its version, and made my own fix for taffybar itself, that should allow us to simply use newer versions that are actually on hackage instead of using patches.
