From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythia: 8.304 -> 8.305
Date: Mon, 03 May 2021 22:12:46 +0000
Message-ID: <121629.c831568087@nixpkgs.nixlore.dev>
In-Reply-To: <121629@nixpkgs.nixlore.dev>
References: <121629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121629#issuecomment-831568087
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121629` at 5a57d961 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pythia
- sacrifice

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/physics/pythia/default.nix:12:3:
```
   |
12 |   buildInputs = [ boost fastjet hepmc zlib rsync lhapdf ];
   |   ^
```
--------

Result of `nixpkgs-review pr 121629` at 2d4dcb03 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pythia
- sacrifice
