From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.6 -> 0.4.7
Date: Tue, 23 Feb 2021 07:23:58 +0000
Message-ID: <114079.c783970147@nixpkgs.nixlore.dev>
In-Reply-To: <114079@nixpkgs.nixlore.dev>
References: <114079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114079#issuecomment-783970147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114079` at 52740940 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- hydra-unstable <https://gist.github.com/fb5fb6578e666acdb5f07d66a591a1c3>
- mdbook <https://gist.github.com/1149165aecd730460113c20ef16ca100>
- nix-update <https://gist.github.com/a2ad45dd0f3df57e92dde938ab69822b>
- nixFlakes <https://gist.github.com/93d5ea427801a49ffd4ff3f710673363> (nixUnstable)
- nixpkgs-review <https://gist.github.com/6b0037bc9e5a8a9367aecd8cebcdd557>

  1 suggestion:

- warning: unused-argument

Unused argument: `darwin`.
Near pkgs/tools/text/mdbook/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices, darwin }:
  |                                                             ^
```
