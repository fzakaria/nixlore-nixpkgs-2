From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.9.0 -> 2.12.9.1
Date: Sat, 27 Mar 2021 07:35:50 +0000
Message-ID: <117760.c808680415@nixpkgs.nixlore.dev>
In-Reply-To: <117760@nixpkgs.nixlore.dev>
References: <117760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117760#issuecomment-808680415
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117760` at 190a6f04 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- calc

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/calc/default.nix:23:3:
```
   |
23 |   buildInputs = [ util-linux ]
   |   ^
```
--------

Result of `nixpkgs-review pr 117760` at 190a6f04 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- calc

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/science/math/calc/default.nix:23:3:
```
   |
23 |   buildInputs = [ util-linux ]
   |   ^
```
