From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: 0.6.6 -> 0.6.7
Date: Wed, 21 Jul 2021 22:23:51 +0000
Message-ID: <130893.c884537721@nixpkgs.nixlore.dev>
In-Reply-To: <130893@nixpkgs.nixlore.dev>
References: <130893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130893#issuecomment-884537721
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130893` at b1408356 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- interception-tools

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"/usr/include/libevdev-1.0"' doesn't match anything in file 'CMakeLists.txt'
Near pkgs/tools/inputmethods/interception-tools/default.nix:24:0:
```
   |
24 |     description = "A minimal composable infrastructure on top of libudev and libevdev";
   | ^
```
