From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sun, 05 Mar 2023 09:22:15 +0000
Message-ID: <212828.c1455035581@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1455035581
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to update the vm to unstable
1. `sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos`
2. `sudo nixos-rebuild switch --upgrade`
3. `reboot`
4. `plasmashell -v` still segfaults, only that the version shown is 5.27.2
5. `nix-shell -p latte-dock --run latte-dock` still nothing happens when clicking on items in the dock
