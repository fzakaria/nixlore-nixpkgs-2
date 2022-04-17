From: "animaldaydream" <animaldaydream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Sun, 17 Apr 2022 07:31:04 +0000
Message-ID: <163374.c1100822755@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1100822755
X-GitHub-Login: animaldaydream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use nix on macOS. I have `https://github.com/nixos/nixpkgs/archive/master.tar.gz nixpkgs` in `~/.nix-channels`.
> 
> For a month or so now, I get this error whenever running `nix-env -u` after `nix-channel --update`:
> 
> ```
> error: file 'REPEAT' was not found in the Nix search path (add it using $NIX_PATH or -I)
> ```
> 
> I know from the above that I can work around it with `NIX_PATH="REPEAT=/dev/null"`, which does work, but it's not clear from the above comments what I'm supposed to do to fix it permanently?

Upgrading in a root shell fixed it for me. I also use the unstable channel and am on Fedora 35 however.

I reinstalled Nix and rebooted twice just to fix this issue. I was *pretty* sure I had messed up something, and obviously I had the freshest packages on my user profile, so I don't understand what I did right to fix it.
