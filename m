From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine fails to launch anything
Date: Sun, 16 Oct 2022 17:51:01 +0000
Message-ID: <189567.c1280019360@nixpkgs.nixlore.dev>
In-Reply-To: <189567@nixpkgs.nixlore.dev>
References: <189567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189567#issuecomment-1280019360
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue. I've worked around this for the time being by installing the previously packaged version of wine stable (6.0.2 instead of 7), like this:
```nix
      (import (builtins.fetchTarball {
        url =
          "https://github.com/NixOS/nixpkgs/archive/7342cdc70156522050ce813386f6e159ca749d82.tar.gz";
      }) { }).wineWowPackages.stable # 6.0.2

```
