From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ashuffle: 3.4.0 -> 3.10.1
Date: Wed, 17 Feb 2021 16:59:59 +0000
Message-ID: <113413.c780700752@nixpkgs.nixlore.dev>
In-Reply-To: <113413@nixpkgs.nixlore.dev>
References: <113413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113413#issuecomment-780700752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113413` at 3a367a7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ashuffle <https://gist.github.com/1e0725056d74a933ee6e2e9ee46dec04>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/audio/ashuffle/default.nix:24:3:
```
   |
24 |   nativeBuildInputs = [ cmake pkg-config meson ninja ];
   |   ^
```
--------

Result of `nixpkgs-review pr 113413` at 3a367a7d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ashuffle <https://gist.github.com/38daddb2c9497ecdf3172e0ec4aa2110>

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/applications/audio/ashuffle/default.nix:24:3:
```
   |
24 |   nativeBuildInputs = [ cmake pkg-config meson ninja ];
   |   ^
```
