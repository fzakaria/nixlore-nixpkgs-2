From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cemu: 2.0-36 -> 2.0-39
Date: Fri, 19 May 2023 12:42:37 +0000
Message-ID: <231786.c1554516799@nixpkgs.nixlore.dev>
In-Reply-To: <231786@nixpkgs.nixlore.dev>
References: <231786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231786#issuecomment-1554516799
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see cemu complaining about lack of gamemode and I got `gamemoded` running. I assume it's working.
EDIT: Same thing if I omit `.lib` too.
```diff
- substituteInPlace dependencies/gamemode/lib/gamemode_client.h --replace "libgamemode.so.0" "${gamemode.lib}/lib/libgamemode.so.0"
+ substituteInPlace dependencies/gamemode/lib/gamemode_client.h --replace "libgamemode.so.0" "${gamemode}/lib/libgamemode.so.0"
```
