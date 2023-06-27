From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild build-vm-with-bootloader` size + hang regression
Date: Tue, 27 Jun 2023 14:19:53 +0000
Message-ID: <240086.c1609606673@nixpkgs.nixlore.dev>
In-Reply-To: <240086@nixpkgs.nixlore.dev>
References: <240086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240086#issuecomment-1609606673
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're definitely right about this, it's an annoying one, an hope for this is https://github.com/NixOS/nixpkgs/pull/227883 and enable it for build-vm-with-bootloader.
But there is a correctness issue into testing by reusing the host Nix store rather than building your own one and LKL is definitely also a second problem in the whole thing.

Anyway, this is on my radar, but it will probably take some time to get it properly sorted out for all cases.
