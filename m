From: "svavs" <svavs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Translation missing from certain Cinnamon components
Date: Sat, 22 May 2021 17:56:46 +0000
Message-ID: <121307.c846442901@nixpkgs.nixlore.dev>
In-Reply-To: <121307@nixpkgs.nixlore.dev>
References: <121307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121307#issuecomment-846442901
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mkg20001 yes. I've done a first install from the NixOS KDE iso and then, after switching to Cinnamon, I had to add `environment.systemPackages = with pkgs; [ cinnamon.cinnamon-translations ];` to have the package installed and the italian interface. 
Anyway, now I have the control center in my main locale, but the shutdown and disconnect menus are recently again in english, don't know why.

Forgive my ignorance, but for what reason `mintlocale` does not respect the NixOS principles? It's still a useful package to have in Cinnamon (otherwise in the control center is missing the Language section).
