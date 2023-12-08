From: "PoisonPhang" <PoisonPhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password GUI fails to Initialize
Date: Fri, 08 Dec 2023 15:54:16 +0000
Message-ID: <237573.c1847429442@nixpkgs.nixlore.dev>
In-Reply-To: <237573@nixpkgs.nixlore.dev>
References: <237573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237573#issuecomment-1847429442
X-GitHub-Login: PoisonPhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved, I previously had used `nix-env` to install 1Password on this system (a long time ago) and was currently trying to install it via a home-manager config via nix flakes. This resulted in two 1Password binaries on my system: the updated one supplied by my flake, and the old `nix-env` supplied one that was taking precedence.

Using `nix-env` to remove the old 1Password version resolved this for me :tada:
