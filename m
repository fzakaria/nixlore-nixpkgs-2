From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emplace: 0.4.4 -> 1.0.0
Date: Thu, 11 Feb 2021 16:23:23 +0000
Message-ID: <112787.c777616870@nixpkgs.nixlore.dev>
In-Reply-To: <112787@nixpkgs.nixlore.dev>
References: <112787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112787#issuecomment-777616870
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112787` at 80185972 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- emplace <https://gist.github.com/2952766438434d63c5fe81fc12e43e44>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/package-management/emplace/default.nix:19:5:
```
   |
19 |     license = licenses.agpl3;
   |     ^
```
