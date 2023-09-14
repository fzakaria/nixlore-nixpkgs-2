From: "Animeshz" <Animeshz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils not on scope at install-grub.pl
Date: Thu, 14 Sep 2023 16:26:49 +0000
Message-ID: <241356.c1719771724@nixpkgs.nixlore.dev>
In-Reply-To: <241356@nixpkgs.nixlore.dev>
References: <241356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241356#issuecomment-1719771724
X-GitHub-Login: Animeshz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So is there a temporary workaround for this at the moment, if anybody was able to bypass the error?

PS: Nvm I sudo edited the script and hardcoded the path `/nix/var/nix/profiles/system/sw/bin/rmdir` there in `nixos-install:209`. I know not good to sudo edit cryptographically hashed nix path, but anyway, it works till the moment things are installed.
