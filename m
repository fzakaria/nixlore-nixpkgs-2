From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mininet: 2.3.0d6 -> 2.3.0
Date: Thu, 10 Jun 2021 12:09:41 +0000
Message-ID: <126470.c858565904@nixpkgs.nixlore.dev>
In-Reply-To: <126470@nixpkgs.nixlore.dev>
References: <126470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126470#issuecomment-858565904
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126470` at 9d57cca9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mininet
- python38Packages.mininet-python
- python39Packages.mininet-python

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

help2man is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/virtualization/mininet/default.nix:27:3:
```
   |
27 |   buildInputs = [ python which help2man ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/virtualization/mininet/default.nix:27:3:
```
   |
27 |   buildInputs = [ python which help2man ];
   |   ^
```
--------

Result of `nixpkgs-review pr 126470` at 9d57cca9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mininet
- python38Packages.mininet-python
- python39Packages.mininet-python
