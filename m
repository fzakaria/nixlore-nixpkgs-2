From: "PartemImperium" <PartemImperium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stats
Date: Sun, 09 Jan 2022 06:26:11 +0000
Message-ID: <153577.c1008238984@nixpkgs.nixlore.dev>
In-Reply-To: <153577@nixpkgs.nixlore.dev>
References: <153577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153577#issuecomment-1008238984
X-GitHub-Login: PartemImperium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu 
I was looking into getting stats in nix as well. I haven't made any nix packages from source yet so I don't know how much help I could be in that front but usually when I want to manage an app through nix and it doesn't exist yet I add it in an overlay package that just downloads the bin to get something working. I have a working overlay that downloads their release in nix in my dotfiles (https://github.com/PartemImperium/dotfiles/blob/5b445f00db03bf2cc0c0bfdf7945b1134a436bab/dot_config/nixpkgs/overlays/stats.nix). If you put that file in ~/.config/nixpkgs/overlays it will be available as pkgs.stats.

Side note whenever I get to building from source I plan on making a PR (if it doesnt exist by then). But I don't know when I will get to figuring out how to build swift apps from source within nix. If there are any good examples someone could point me to I could take a stab at it.
