From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yder: 1.4.12 -> 1.4.13
Date: Mon, 15 Mar 2021 20:40:00 +0000
Message-ID: <116468.c799736063@nixpkgs.nixlore.dev>
In-Reply-To: <116468@nixpkgs.nixlore.dev>
References: <116468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116468#issuecomment-799736063
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116468` at 021fa971 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- yder <https://gist.github.com/b462a8aac190f994498e84b646649d60>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/yder/default.nix:42:5:
```
   |
42 |     license = licenses.lgpl21;
   |     ^
```
