From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.9.11 -> 0.9.12
Date: Thu, 20 May 2021 01:24:19 +0000
Message-ID: <123737.c844610174@nixpkgs.nixlore.dev>
In-Reply-To: <123737@nixpkgs.nixlore.dev>
References: <123737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123737#issuecomment-844610174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123737` at 2fb60ab2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- latte-dock
- tests.trivial

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/latte-dock/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 123737` at 2fb60ab2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- latte-dock
