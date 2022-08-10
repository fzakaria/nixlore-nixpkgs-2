From: "sputn1ck" <sputn1ck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login screen blanks out on fresh install - Framework Intel 12 Gen
Date: Wed, 10 Aug 2022 10:19:31 +0000
Message-ID: <183955.c1210468614@nixpkgs.nixlore.dev>
In-Reply-To: <183955@nixpkgs.nixlore.dev>
References: <183955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183955#issuecomment-1210468614
X-GitHub-Login: sputn1ck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully installed NixOS on my framework 12th gen. 

I encountered the same problem as you. What I did was press `ctrl+alt+f1` to get in a terminal and update my `configuration.nix` with the line `
  boot.kernelPackages = pkgs.linuxPackages_5_18;`. I also disabled secure boot in the BIOS. Then after a restart, gnome worked fine.
