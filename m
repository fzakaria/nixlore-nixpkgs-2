From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.16.0 -> 1.16.2
Date: Sun, 21 Feb 2021 15:12:56 +0000
Message-ID: <113912.c782873387@nixpkgs.nixlore.dev>
In-Reply-To: <113912@nixpkgs.nixlore.dev>
References: <113912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113912#issuecomment-782873387
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113912` at c328e715 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- esphome <https://gist.github.com/c4fc520cbb04447bc0aa88b290ca7fa7>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/misc/esphome/default.nix:1:57:
```
  |
1 | { lib, python3, platformio, esptool, git, protobuf3_12, fetchpatch }:
  |                                                         ^
```
