From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aqualogic: init at 2.3
Date: Sat, 13 Feb 2021 13:01:36 +0000
Message-ID: <113000.c778616111@nixpkgs.nixlore.dev>
In-Reply-To: <113000@nixpkgs.nixlore.dev>
References: <113000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113000#issuecomment-778616111
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113000` at e348105a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.aqualogic <https://gist.github.com/2d19fe7d00557b29420c02373d4e2608>
- python38Packages.aqualogic <https://gist.github.com/9eba1528fc01e8b076e1baf7f76164fb>
- python39Packages.aqualogic <https://gist.github.com/b98891ced4fd3b4dec3bd79342bc53df>

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/aqualogic/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
