From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.node2nix: backport patch to reduce derivation sizes
Date: Wed, 20 Oct 2021 11:34:35 +0000
Message-ID: <142319.c947578944@nixpkgs.nixlore.dev>
In-Reply-To: <142319@nixpkgs.nixlore.dev>
References: <142319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142319#issuecomment-947578944
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still working on this, no need to comment yet. Should've marked it as a draft. All node2nix generated packages need changes now. But this is exciting:

```
❯ nix-instantiate -A zigbee2mqtt
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/rnznlzsfg8p627m1139wd5hiw5jbgna4-zigbee2mqtt-1.20.0.drv
❯ du -h /nix/store/rnznlzsfg8p627m1139wd5hiw5jbgna4-zigbee2mqtt-1.20.0.drv
1008K	/nix/store/rnznlzsfg8p627m1139wd5hiw5jbgna4-zigbee2mqtt-1.20.0.drv
```
