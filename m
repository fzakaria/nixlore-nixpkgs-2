From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kid3: 3.8.5 -> 3.8.6
Date: Tue, 23 Mar 2021 15:08:07 +0000
Message-ID: <117356.c804981261@nixpkgs.nixlore.dev>
In-Reply-To: <117356@nixpkgs.nixlore.dev>
References: <117356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117356#issuecomment-804981261
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117356` at 360578d4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kid3

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automoc4 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/kid3/default.nix:19:3:
```
   |
19 |   buildInputs = [ python3 ffmpeg_3 phonon automoc4 chromaprint
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/kid3/default.nix:19:3:
```
   |
19 |   buildInputs = [ python3 ffmpeg_3 phonon automoc4 chromaprint
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/kid3/default.nix:19:3:
```
   |
19 |   buildInputs = [ python3 ffmpeg_3 phonon automoc4 chromaprint
   |   ^
```
--------

Result of `nixpkgs-review pr 117356` at 360578d4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kid3

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

automoc4 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/kid3/default.nix:19:3:
```
   |
19 |   buildInputs = [ python3 ffmpeg_3 phonon automoc4 chromaprint
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook-xsl-nons is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/kid3/default.nix:19:3:
```
   |
19 |   buildInputs = [ python3 ffmpeg_3 phonon automoc4 chromaprint
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

docbook_xml_dtd_45 is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/kid3/default.nix:19:3:
```
   |
19 |   buildInputs = [ python3 ffmpeg_3 phonon automoc4 chromaprint
   |   ^
```
