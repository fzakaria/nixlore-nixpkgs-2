From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tellico: 3.3.3 -> 3.4
Date: Sat, 03 Apr 2021 12:23:45 +0000
Message-ID: <118396.c812858327@nixpkgs.nixlore.dev>
In-Reply-To: <118396@nixpkgs.nixlore.dev>
References: <118396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118396#issuecomment-812858327
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118396` at 12f51534 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tellico

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

extra-cmake-modules is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/tellico/default.nix:46:3:
```
   |
46 |   buildInputs = [
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/tellico/default.nix:68:5:
```
   |
68 |     license = with licenses; [ gpl2 gpl3 ];
   |     ^
```
- warning: unused-argument

Unused argument: `kinit`.
Near pkgs/applications/misc/tellico/default.nix:7:3:
```
  |
7 | , kinit
  |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/tellico/default.nix:68:5:
```
   |
68 |     license = with licenses; [ gpl2 gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 118396` at b92a0029 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tellico
