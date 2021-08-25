From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: use ffmpeg_4 instead of ffmpeg_3
Date: Wed, 25 Aug 2021 13:58:25 +0000
Message-ID: <135662.c905525349@nixpkgs.nixlore.dev>
In-Reply-To: <135662@nixpkgs.nixlore.dev>
References: <135662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135662#issuecomment-905525349
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135662` at d26e4f5f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tvheadend

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/tvheadend/default.nix:31:3:
```
   |
31 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/tvheadend/default.nix:78:5:
```
   |
78 |     license = licenses.gpl3;
   |     ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/tvheadend/default.nix:31:3:
```
   |
31 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 135662` at d26e4f5f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tvheadend
