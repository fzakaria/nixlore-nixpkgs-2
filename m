From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntrally: 2.6.1 -> 2.6.2
Date: Sat, 04 Jun 2022 04:06:36 +0000
Message-ID: <176001.c1146523605@nixpkgs.nixlore.dev>
In-Reply-To: <176001@nixpkgs.nixlore.dev>
References: <176001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176001#issuecomment-1146523605
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default stdenv has gcc11

Please remove the stdenv override from all-packages.nix

```
  stuntrally = callPackage ../games/stuntrally
    { stdenv = gcc10StdenvCompat; ogre = ogre1_9; mygui = mygui.override { withOgre = true; }; };
```
