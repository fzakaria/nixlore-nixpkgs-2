From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: retroarchFull - build failure of libretro-picodrive-unstable-2022-12-20
Date: Thu, 02 Feb 2023 17:51:43 +0000
Message-ID: <213793.c1414137418@nixpkgs.nixlore.dev>
In-Reply-To: <213793@nixpkgs.nixlore.dev>
References: <213793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213793#issuecomment-1414137418
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine to me:

```
$ nix-build -A libretro.picodrive
/nix/store/jlny0nxlwj1dl67m9csalabrii25lqy1-libretro-picodrive-unstable-2022-12-20
```

It is even in Hydra.

Commit: 695a83030fa42cf02f8cd106b00718c45c82d671
