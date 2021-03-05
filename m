From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.2.0 -> 1.3.0
Date: Fri, 05 Mar 2021 12:51:25 +0000
Message-ID: <115183.c791399930@nixpkgs.nixlore.dev>
In-Reply-To: <115183@nixpkgs.nixlore.dev>
References: <115183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115183#issuecomment-791399930
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115183` at ef42886b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lorri <https://gist.github.com/805b6b39b96dca6f57ff9c3f16d85416>

  1 suggestion:

- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/tools/misc/lorri/default.nix:6:3:
```
  |
6 | , runtimeShell
  |   ^
```
--------

Result of `nixpkgs-review pr 115183` at ef42886b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lorri <https://gist.github.com/e51ba94e4c110bec58d3d7398ae67ace>

  1 suggestion:

- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/tools/misc/lorri/default.nix:6:3:
```
  |
6 | , runtimeShell
  |   ^
```
