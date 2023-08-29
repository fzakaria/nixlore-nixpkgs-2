From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Tue, 29 Aug 2023 11:10:20 +0000
Message-ID: <241518.c1697237213@nixpkgs.nixlore.dev>
In-Reply-To: <241518@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1697237213
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately nix's expected nix_path can change at any time

Do any people often change their nix path? I think in the most situation, people will decide nix path at first time when they use nix, such as `~/.nix-profile` or `~/.local/state/nix/profile`, then just use it always. Change `use-xdg-base-directories` should be a rare situation, so for most people, one of `~/.nix-profile` and `~/.local/state/nix/profile` work, not both? Is it necessary to enable both of them for all people?
