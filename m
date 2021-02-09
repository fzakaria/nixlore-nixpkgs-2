From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bschaffl: 1.4.2 -> 1.4.4
Date: Tue, 09 Feb 2021 07:21:54 +0000
Message-ID: <112473.c775729699@nixpkgs.nixlore.dev>
In-Reply-To: <112473@nixpkgs.nixlore.dev>
References: <112473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112473#issuecomment-775729699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112473` at abd7ea54 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bschaffl <https://gist.github.com/59f88d755da9f5d89f6e37451545d546>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bschaffl/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
