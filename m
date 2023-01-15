From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: include a substitutable copy of the manual
Date: Sun, 15 Jan 2023 22:19:49 +0000
Message-ID: <210966.c1383268306@nixpkgs.nixlore.dev>
In-Reply-To: <210966@nixpkgs.nixlore.dev>
References: <210966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210966#issuecomment-1383268306
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

non-minimal installers have documentation enabled: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix#L26. ~~not including it in minimal isos sounds somewhat reasonable, those aren't going to be very useful without an internet connection anyway.~~ (turns out that will always override the minimal profile anyway, so the manua is always included. verified it against a minimal iso boot too, manual was definitely available)
