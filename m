From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotop: 4.1.4 -> 4.2.0
Date: Fri, 30 Sep 2022 23:09:18 +0000
Message-ID: <193597.c1264119870@nixpkgs.nixlore.dev>
In-Reply-To: <193597@nixpkgs.nixlore.dev>
References: <193597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193597#issuecomment-1264119870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is missing a man output to install the manpage into.

```nix
  outputs = [
    "out"
    "man"
  ];
```
