From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _3mux: 1.0.1 -> 1.1.0
Date: Sun, 14 Mar 2021 02:29:45 +0000
Message-ID: <116272.c798821777@nixpkgs.nixlore.dev>
In-Reply-To: <116272@nixpkgs.nixlore.dev>
References: <116272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116272#issuecomment-798821777
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116272` at b5b14ad6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _3mux <https://gist.github.com/ca2ce28f72dcc87d71906f0850a2ea38>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/3mux/default.nix:14:3:
```
   |
14 |   buildInputs = [ makeWrapper ];
   |   ^
```
--------

Result of `nixpkgs-review pr 116272` at b5b14ad6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- _3mux <https://gist.github.com/b5c5b14b49baf5909c6893f2c0e5ff53>

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/3mux/default.nix:14:3:
```
   |
14 |   buildInputs = [ makeWrapper ];
   |   ^
```
