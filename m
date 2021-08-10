From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobuilder: 1.2 -> 1.3
Date: Tue, 10 Aug 2021 15:10:07 +0000
Message-ID: <133373.c896112753@nixpkgs.nixlore.dev>
In-Reply-To: <133373@nixpkgs.nixlore.dev>
References: <133373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133373#issuecomment-896112753
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133373` at 31a66b92 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- distrobuilder

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

squashfsTools is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/virtualization/distrobuilder/default.nix:36:3:
```
   |
36 |   buildInputs = bins;
   |   ^
```
--------

Result of `nixpkgs-review pr 133373` at 31a66b92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- distrobuilder
