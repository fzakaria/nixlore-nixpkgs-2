From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.audioread: remove input pytestrunner
Date: Wed, 09 Jun 2021 09:59:34 +0000
Message-ID: <126323.c857560833@nixpkgs.nixlore.dev>
In-Reply-To: <126323@nixpkgs.nixlore.dev>
References: <126323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126323#issuecomment-857560833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126323` at 1588db35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tts

  9 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.audioread
- python38Packages.librosa
- python38Packages.pyacoustid
- python39Packages.audioread
- python39Packages.pyacoustid

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/audioread/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/audioread/default.nix:19:0:
```
   |
19 |     description = "Cross-platform audio decoding";
   | ^
```
--------

Result of `nixpkgs-review pr 126323` at 1588db35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tts

  9 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.audioread
- python38Packages.librosa
- python38Packages.pyacoustid
- python39Packages.audioread
- python39Packages.pyacoustid

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/audioread/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/audioread/default.nix:19:0:
```
   |
19 |     description = "Cross-platform audio decoding";
   | ^
```
