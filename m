From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: use ffmpeg instead of ffmpeg_3
Date: Mon, 17 May 2021 10:15:08 +0000
Message-ID: <123344.c842202468@nixpkgs.nixlore.dev>
In-Reply-To: <123344@nixpkgs.nixlore.dev>
References: <123344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123344#issuecomment-842202468
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123344` at c06b7e8c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- vdrPlugins.xineliboutput

  4 packages built successfully:

- doodle
- gnunet
- gnunet-gtk
- libextractor

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libextractor/default.nix:48:3:
```
   |
48 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rpm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libextractor/default.nix:48:3:
```
   |
48 |   buildInputs =
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

libtool is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/libextractor/default.nix:48:3:
```
   |
48 |   buildInputs =
   |   ^
```
--------

Result of `nixpkgs-review pr 123344` at c06b7e8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- doodle
- gnunet
- gnunet-gtk
- libextractor
