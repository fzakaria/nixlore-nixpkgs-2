From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.26.501.gbe11e53b-15 -> 1.1.42.622.gbd112320-37
Date: Thu, 08 Oct 2020 21:35:47 +0000
Message-ID: <99924.c705836571@nixpkgs.nixlore.dev>
In-Reply-To: <99924@nixpkgs.nixlore.dev>
References: <99924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99924#issuecomment-705836571
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau Ok, noob question... I have this branch checked out but nix-shell is not doing what I'd expect:
```
nixpkgs on  upkeep-bot/spotify-unwrapped-1.1.42.622.gbd112320-37-1602046083 [?] took 27s 
> nix-shell /home/skainswo/dev/nixpkgs -p spotify --pure         
```
gives me a shell with the old spotify version that still works. What's the right way to drop into a nix-shell with the development version?
