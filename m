From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Calamares installer
Date: Sat, 05 Jun 2021 22:43:28 +0000
Message-ID: <100475.c855305818@nixpkgs.nixlore.dev>
In-Reply-To: <100475@nixpkgs.nixlore.dev>
References: <100475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100475#issuecomment-855305818
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not GUI, but I created https://github.com/samuela/nixos-up for exactly this purpose. IMHO as long as it doesn't make the user think too much, I think a CLI installer is fine. With that in mind nixos-up strives to get you into a working install as quickly as possible, with the assumption that the user can modify settings to their personal liking from there.

Some ways nixos-up could be improved:
* Support resizing existing partitions such that it's not a "wipe the disk" kind of install.
* Integrate more smoothly into the ISO experience so the user doesn't have to write `sudo nix-shell <long-url...>`.
