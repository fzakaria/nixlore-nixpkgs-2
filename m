From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: 3.14.1 -> 3.15.1
Date: Tue, 09 Mar 2021 19:12:44 +0000
Message-ID: <115574.c794326216@nixpkgs.nixlore.dev>
In-Reply-To: <115574@nixpkgs.nixlore.dev>
References: <115574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115574#issuecomment-794326216
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115574` at 95d96bbf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- SPAdes <https://gist.github.com/b045b16c7ec03d8b583c39e0b20d909b>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/biology/spades/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
