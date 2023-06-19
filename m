From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.3 -> 1.0.4
Date: Mon, 19 Jun 2023 19:04:26 +0000
Message-ID: <238612.c1597630239@nixpkgs.nixlore.dev>
In-Reply-To: <238612@nixpkgs.nixlore.dev>
References: <238612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238612#issuecomment-1597630239
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, full tests done with this push
```
rm -r ~/.xlcore/wineprefix
rm -r ~/.xlcore/compatibilitytool/beta
NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#xivlauncher
```
