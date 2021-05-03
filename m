From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardboard: init at 0.0.0-unstable=2021-01-21
Date: Mon, 03 May 2021 21:48:46 +0000
Message-ID: <121625.c831556920@nixpkgs.nixlore.dev>
In-Reply-To: <121625@nixpkgs.nixlore.dev>
References: <121625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121625#issuecomment-831556920
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121625` at e6645c54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cardboard

  1 suggestion:

- warning: unused-argument

Unused argument: `wlroots`.
Near pkgs/applications/window-managers/cardboard/default.nix:23:3:
```
   |
23 | , wlroots
   |   ^
```
