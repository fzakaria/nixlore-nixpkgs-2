From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 20:34:01 +0000
Message-ID: <100655.c771963180@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771963180
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I got the issue wrong. I also don't have them in the cache, and smcv confirms it shouldn't be necessary. Then, for some reason, they are not being copied to the container. Could you give us the log in `~/steam.log` from running

```sh
CAPSULE_DEBUG=all PRESSURE_VESSEL_VERBOSE=1 steam 2>&1 | tee ~/steam.log
```

and trying to fire up a game, @ashkitten?
