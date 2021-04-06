From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytube: 10.6.1 -> 10.7.1
Date: Tue, 06 Apr 2021 15:51:26 +0000
Message-ID: <118672.c814231012@nixpkgs.nixlore.dev>
In-Reply-To: <118672@nixpkgs.nixlore.dev>
References: <118672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118672#issuecomment-814231012
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118672` at 408399ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pytube
- python39Packages.pytube
- spotdl

  1 suggestion:

- warning: unused-argument

Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/pytube/default.nix:5:3:
```
  |
5 | , typing-extensions
  |   ^
```
--------

Result of `nixpkgs-review pr 118672` at 9fa74cc5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.pytube
- python39Packages.pytube
- spotdl
