From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: 0.0.14 -> 0.20.1
Date: Fri, 18 Dec 2020 18:05:40 +0000
Message-ID: <101053.c748235868@nixpkgs.nixlore.dev>
In-Reply-To: <101053@nixpkgs.nixlore.dev>
References: <101053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101053#issuecomment-748235868
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to bump on this thread but I've had a heck of a time trying to get this running and I'm just looking for some guidance. I've tried using:

```
[Legendary]

[Sugar]
wrapper = "/home/thorny/.local/share/Steam/steamapps/common/Proton 5.13/proton" run
no_wine = true

[Sugar.env]
WINEPREFIX = /home/thorny/legendary/rocketleague/pfx/
STEAM_COMPAT_DATA_PATH = /home/thorny/legendary/rocketleague
```

as a config to get it working but it's having issues. I think it's something to do with the FHS so I've also tried adding `steam-run` at the beginning of the wrapper command and a screen launches but then errors with:

```
Attempting to call PsyNet_X.QueueRPC() without a primary connection.
```

I've tried searching the wiki/discourse and asking in the discord but there seems to be very few people who use this application.
