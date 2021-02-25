From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: 0.17.3 -> 0.18.2
Date: Thu, 25 Feb 2021 21:36:55 +0000
Message-ID: <114405.c786244359@nixpkgs.nixlore.dev>
In-Reply-To: <114405@nixpkgs.nixlore.dev>
References: <114405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114405#issuecomment-786244359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114405` at 66299575 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tree-sitter <https://gist.github.com/77471c07c552092e8d240862bfaa1fae>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/parsing/tree-sitter/default.nix:2:30:
```
  |
2 | , fetchgit, fetchFromGitHub, fetchurl
  |                              ^
```
