From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fdroidserver: 1.1.9 -> 2.0.3
Date: Sun, 11 Jul 2021 12:33:28 +0000
Message-ID: <129931.c877791959@nixpkgs.nixlore.dev>
In-Reply-To: <129931@nixpkgs.nixlore.dev>
References: <129931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129931#issuecomment-877791959
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129931` at e41faa06 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fdroidserver

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyasn1-modules == 0.2.1' doesn't match anything in file 'setup.py'
Near pkgs/development/tools/fdroidserver/default.nix:58:0:
```
   |
58 |     description = "Server and tools for F-Droid, the Free Software repository system for Android";
   | ^
```
--------

Result of `nixpkgs-review pr 129931` at e41faa06 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fdroidserver

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pyasn1-modules == 0.2.1' doesn't match anything in file 'setup.py'
Near pkgs/development/tools/fdroidserver/default.nix:58:0:
```
   |
58 |     description = "Server and tools for F-Droid, the Free Software repository system for Android";
   | ^
```
