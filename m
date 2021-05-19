From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-qt: 1.1.4 -> 1.3.0
Date: Wed, 19 May 2021 06:24:51 +0000
Message-ID: <123629.c843783325@nixpkgs.nixlore.dev>
In-Reply-To: <123629@nixpkgs.nixlore.dev>
References: <123629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123629#issuecomment-843783325
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123629` at e4dc552a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- adwaita-qt
- tests.trivial

  1 suggestion:

- warning: unused-argument

Unused argument: `pantheon`.
Near pkgs/data/themes/adwaita-qt/default.nix:9:3:
```
  |
9 | , pantheon
  |   ^
```
