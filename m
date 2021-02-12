From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripcord: 0.4.26 -> 0.4.28
Date: Fri, 12 Feb 2021 11:48:02 +0000
Message-ID: <112889.c778148714@nixpkgs.nixlore.dev>
In-Reply-To: <112889@nixpkgs.nixlore.dev>
References: <112889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112889#issuecomment-778148714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112889` at c6daf45c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ripcord <https://gist.github.com/21241e8e280ad7a8ff95ef5bf36b2322>

  2 suggestions:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/networking/instant-messengers/ripcord/default.nix:3:54:
```
  |
3 |   autoPatchelfHook, desktop-file-utils, imagemagick, makeWrapper,
  |                                                      ^
```
- warning: unused-argument

Unused argument: `zlib`.
Near pkgs/applications/networking/instant-messengers/ripcord/default.nix:4:56:
```
  |
4 |   twemoji-color-font, xorg, libsodium, libopus, libGL, zlib, alsaLib }:
  |                                                        ^
```
