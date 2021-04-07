From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yalexs: init at 1.1.10
Date: Wed, 07 Apr 2021 23:01:39 +0000
Message-ID: <118766.c815315046@nixpkgs.nixlore.dev>
In-Reply-To: <118766@nixpkgs.nixlore.dev>
References: <118766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118766#issuecomment-815315046
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118766` at 9dcf2db3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pubnubsub-handler <https://gist.github.com/a6e635cb993606e12c97cb57c51ce8ab>
- python39Packages.pubnubsub-handler <https://gist.github.com/432697b63175f545945399a29a7059a1>

  4 packages built successfully:

- python38Packages.pubnub
- python38Packages.yalexs
- python39Packages.pubnub
- python39Packages.yalexs

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-pycryptodomex-3.10.1

Near pkgs/development/python-modules/pubnub/default.nix:32:3:
```
   |
32 |   checkInputs = [
   |   ^
```
Near pkgs/development/python-modules/pubnub/default.nix:25:3:
```
   |
25 |   propagatedBuildInputs = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118766` at 712ab79a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.yalexs
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.yalexs
