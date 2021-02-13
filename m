From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aqualogic: init at 2.3
Date: Sat, 13 Feb 2021 13:19:34 +0000
Message-ID: <113000.c778618254@nixpkgs.nixlore.dev>
In-Reply-To: <113000@nixpkgs.nixlore.dev>
References: <113000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113000#issuecomment-778618254
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113000` at e348105a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.aqualogic <https://gist.github.com/30aee0df7f5021d34f84cb397425ee72>
- python38Packages.aqualogic <https://gist.github.com/0c439015b85b7f6e47211c5c0f3a0a21>
- python39Packages.aqualogic <https://gist.github.com/eb24fcbfcd860ecdbc9a1c2251090bb7>

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/aqualogic/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
