From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find shared libraries (on master)
Date: Tue, 25 May 2021 14:34:43 +0000
Message-ID: <124368.c847922920@nixpkgs.nixlore.dev>
In-Reply-To: <124368@nixpkgs.nixlore.dev>
References: <124368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124368#issuecomment-847922920
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try moving or removing `~/.config/discord` removing it will remove your fav gifs so back them up first

```
to save discord fav gifs
ctrl shift i
application tab
local storage > https://discord.com
put GIFFavoritesStore in the filter search
copy the value and put it into a file

to restore
do the same as above but paste the old value
```
