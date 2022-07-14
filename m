From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package does not uninstall completely on gentoo
Date: Thu, 14 Jul 2022 02:26:07 +0000
Message-ID: <181415.c1183912413@nixpkgs.nixlore.dev>
In-Reply-To: <181415@nixpkgs.nixlore.dev>
References: <181415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181415#issuecomment-1183912413
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely not a nixpkgs issue.

Check the .config and .local dirs in your home for impurities  and grep for `nix/store`
