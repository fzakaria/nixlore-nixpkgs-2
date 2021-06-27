From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: 0.6.11 -> 0.6.12
Date: Sun, 27 Jun 2021 01:46:54 +0000
Message-ID: <128265.c869085942@nixpkgs.nixlore.dev>
In-Reply-To: <128265@nixpkgs.nixlore.dev>
References: <128265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128265#issuecomment-869085942
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128265` at 6e29c6a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- calibre-web
- python38Packages.pypdf3
- python39Packages.pypdf3

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Babel>=1.3, <2.9' doesn't match anything in file 'setup.cfg'
Near pkgs/servers/calibre-web/default.nix:68:0:
```
   |
68 |     description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'unidecode>=0.04.19,<1.2.0' doesn't match anything in file 'setup.cfg'
Near pkgs/servers/calibre-web/default.nix:68:0:
```
   |
68 |     description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
   | ^
```
--------

Result of `nixpkgs-review pr 128265` at 6e29c6a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- calibre-web
- python38Packages.pypdf3
- python39Packages.pypdf3

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Babel>=1.3, <2.9' doesn't match anything in file 'setup.cfg'
Near pkgs/servers/calibre-web/default.nix:68:0:
```
   |
68 |     description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'unidecode>=0.04.19,<1.2.0' doesn't match anything in file 'setup.cfg'
Near pkgs/servers/calibre-web/default.nix:68:0:
```
   |
68 |     description = "Web app for browsing, reading and downloading eBooks stored in a Calibre database";
   | ^
```
