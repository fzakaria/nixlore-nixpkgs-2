From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sat, 04 Mar 2023 12:33:47 +0000
Message-ID: <212828.c1454725208@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1454725208
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robryk @greydot 
To reproduce the bug described in this issue, a simple way is this:
1. Download the official NixOS virtualbox ova from https://nixos.org/download.html#nixos-virtualbox (22.11.2939.96e18717904 at the date of writing this)
2. Import it in VirtualBox
3. Start the vm
4. Open konsole
5. `plasmashell -v` will segfault
6. `nix-shell -p latte-dock --run latte-dock` will run latte-dock and you will see that clicking on items in the dock does nothing
