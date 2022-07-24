From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ink/Stitch
Date: Sun, 24 Jul 2022 14:46:45 +0000
Message-ID: <133180.c1193332595@nixpkgs.nixlore.dev>
In-Reply-To: <133180@nixpkgs.nixlore.dev>
References: <133180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133180#issuecomment-1193332595
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hacked together a flake for that, but it's **really** hacky.
Electron has been a headache (+the usual JS problems), python dependencies seem to be deprecated etc., and I had to disable Color Palettes to get the GUI working.

Either way, better than nothing I guess: https://codeberg.org/tropf/nix-inkstitch
(I'm kinda against putting my version into the nixpkgs repo just because how wonky it is, and probably a nightmare to update to new releases.)
