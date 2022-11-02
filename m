From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Wed, 02 Nov 2022 18:28:14 +0000
Message-ID: <179323.c1301052013@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1301052013
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For anyone else who's stuck on this and just wants to play Minecraft (as opposed to fixing the broken `minecraft` package), I switched to PolyMC and it works with no issues.

To anyone else who has followed the above advice, beware the following (got this when updating):

```
error: PolyMC has been removed from nixpkgs due to a hostile takeover by a rogue maintainer. The rest of the maintainers have made a fork which is packaged as 'prismlauncher'
```

see more on https://github.com/NixOS/nixpkgs/issues/196480#issue-1412297579.
