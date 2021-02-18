From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.12.0 -> 0.12.2
Date: Thu, 18 Feb 2021 20:19:26 +0000
Message-ID: <113639.c781610241@nixpkgs.nixlore.dev>
In-Reply-To: <113639@nixpkgs.nixlore.dev>
References: <113639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113639#issuecomment-781610241
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113639` at c7040598 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gonic <https://gist.github.com/1497190b90dfeca31e335501290b5f51>

  2 suggestions:

- warning: unused-argument

Unused argument: `ffmpeg`.
Near pkgs/servers/gonic/default.nix:10:30:
```
   |
10 | , transcodingSupport ? true, ffmpeg }:
   |                              ^
```
- warning: unused-argument

Unused argument: `transcodingSupport`.
Near pkgs/servers/gonic/default.nix:10:3:
```
   |
10 | , transcodingSupport ? true, ffmpeg }:
   |   ^
```
