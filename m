From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnonograms: init at 1.4.5
Date: Tue, 11 May 2021 21:43:41 +0000
Message-ID: <122625.c839199177@nixpkgs.nixlore.dev>
In-Reply-To: <122625@nixpkgs.nixlore.dev>
References: <122625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122625#issuecomment-839199177
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122625` at 23403cb1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnonograms

  1 suggestion:

- warning: meson-cmake <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/meson-cmake.md>

Meson uses CMake as a fallback dependency resolution method and it likely is not necessary here. The message about cmake not being found is purely informational.

Near pkgs/games/gnonograms/default.nix:34:3:
```
   |
34 |   nativeBuildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 122625` at 23403cb1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnonograms
