From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation Iso dropping into grub prompt on boot
Date: Sun, 23 May 2021 17:58:42 +0000
Message-ID: <123376.c846601278@nixpkgs.nixlore.dev>
In-Reply-To: <123376@nixpkgs.nixlore.dev>
References: <123376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123376#issuecomment-846601278
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check https://nixpk.gs/pr-tracker.html?pr=124076 for when the PR has made it to nixos-unstable and you can download the ISO. Until then you'll have to check out the repository and run `nix-build ./nixos -A config.system.build.isoImage -I nixos-config=nixos/modules/installer/cd-dvd/installation-cd-`{`minimal`,`graphical-plasma5`,`graphical-gnome`}`.nix` to build your own.
