From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 12:20:05 +0000
Message-ID: <216737.c1434564572@nixpkgs.nixlore.dev>
In-Reply-To: <216737@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1434564572
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ~~I decided at the last moment to rewrite the whole module and kind of left theming for later, I'll add back Qogir as we were using in `budgie-nix`. As for the wallpaper I guess we can keep using the (cooler) nineish-dark-gr{a,e}y instead of the one used in the other desktops.~~ DONE.

- I forgot the plugin support stuff in the heat of the moment, I will add it back. `budgie-nix` has a few plugins for testing until they land in Nixpkgs.

- ~~`budgie-desktop-view` can be put into a separate module as it is in `budgie-nix`, since there's nothing Budgie-specific on it (as far as I know) that wouldn't allow it to run in, for example, a standalone WM. I'm not sure if that's something upstream wants to support (@JoshStrobl).~~

- Some MATE apps require a patch to show up on Budgie, last time I checked those were merged upstream, should I add the patches or wait for the stable releases?
