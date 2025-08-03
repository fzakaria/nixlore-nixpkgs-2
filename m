From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should enable flakes automatically when /etc/nixos/flake.nix is found
Date: Sun, 03 Aug 2025 20:38:00 +0000
Message-ID: <181471.c3148684446@nixpkgs.nixlore.dev>
In-Reply-To: <181471@nixpkgs.nixlore.dev>
References: <181471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181471#issuecomment-3148684446
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this bug is rather old, but I wonder if something has changed since it was reported.

It appears that Nix attempts to determine base directory of flake.nix, and maybe doesn't account for symbolic links?

When running `nixos-rebuild` on unstable, I can see that the experimental flags are being passed at runtime.
