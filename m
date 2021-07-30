From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyanrip: init at 0.7.0
Date: Fri, 30 Jul 2021 13:21:37 +0000
Message-ID: <132071.c889889778@nixpkgs.nixlore.dev>
In-Reply-To: <132071@nixpkgs.nixlore.dev>
References: <132071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132071#issuecomment-889889778
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132071` at f9b4c9a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cyanrip

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/audio/cyanrip/default.nix:25:3:
```
   |
25 |   nativeBuildInputs = [ meson ninja pkg-config cmake ];
   |   ^
```
--------

Result of `nixpkgs-review pr 132071` at f9b4c9a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cyanrip
