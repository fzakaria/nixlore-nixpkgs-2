From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.18.2 -> 0.19.3
Date: Thu, 04 Mar 2021 01:45:22 +0000
Message-ID: <115025.c790218925@nixpkgs.nixlore.dev>
In-Reply-To: <115025@nixpkgs.nixlore.dev>
References: <115025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115025#issuecomment-790218925
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115025` at 81d1cb77 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tree-sitter <https://gist.github.com/cd804cb02a43c9ddfa84ef018e008657>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/parsing/tree-sitter/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
