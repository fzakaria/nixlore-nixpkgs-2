From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation.info.enable broken
Date: Tue, 22 Dec 2020 05:18:37 +0000
Message-ID: <107216.c749344255@nixpkgs.nixlore.dev>
In-Reply-To: <107216@nixpkgs.nixlore.dev>
References: <107216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107216#issuecomment-749344255
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried and failed to reproduce this on [worldofpeace@d449e65](https://github.com/worldofpeace/nixpkgs/commit/d449e65b3178dce35df73ce785832d8f7833bc0a), even with relatively low available memory and every package I could find (>350) that had info pages in `environment.systemPackages`. @worldofpeace guessing your configuration isn’t public?

Yeah, my configuration isn't public atm. The only other input in my configuration would be home-manager... but I don't think it would cause an issue in nixos?

I'm wondering if I have a package in an overlay with an info page that causes an issue, but even then that's really weird and shouldn't happen. Btw, u did reproduce this with nix unstable and a `flake.nix`?
