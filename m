From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Sun, 29 Jan 2023 15:28:15 +0000
Message-ID: <198487.c1407693396@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487#issuecomment-1407693396
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, the game now successfully launches on first start (after removing `~/.rigsofrods/`), so that's indeed fixed.

I can load the "Simple Test Terrain", but the sky and player character are completely black (texture loading issue?), and "Return to menu" crashes the game with

```
terminate called after throwing an instance of 'Ogre::RuntimeAssertionException'
  what():  RuntimeAssertionException: attempting to unload unknown resource: tracks/Character0 in group General in unload at /build/source/OgreMain/src/OgreResourceManager.cpp (line 229)
```
