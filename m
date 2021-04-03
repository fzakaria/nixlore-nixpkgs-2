From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 20.09 -> 21.03
Date: Sat, 03 Apr 2021 19:21:41 +0000
Message-ID: <118426.c812913781@nixpkgs.nixlore.dev>
In-Reply-To: <118426@nixpkgs.nixlore.dev>
References: <118426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118426#issuecomment-812913781
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118426` at 0d12b459 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mediainfo-gui

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/mediainfo-gui/default.nix:13:3:
```
   |
13 |   buildInputs = [ libzen libmediainfo wxGTK30-gtk3 desktop-file-utils libSM
   |   ^
```
--------

Result of `nixpkgs-review pr 118426` at 0d12b459 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mediainfo-gui
