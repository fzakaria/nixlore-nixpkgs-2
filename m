From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catgirl: 1.8 -> 1.9
Date: Mon, 09 Aug 2021 13:53:15 +0000
Message-ID: <133237.c895241866@nixpkgs.nixlore.dev>
In-Reply-To: <133237@nixpkgs.nixlore.dev>
References: <133237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133237#issuecomment-895241866
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133237` at 85199419 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- catgirl

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

man is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/irc/catgirl/default.nix:13:3:
```
   |
13 |   buildInputs = [ libressl man ncurses ];
   |   ^
```
--------

Result of `nixpkgs-review pr 133237` at 85199419 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- catgirl
