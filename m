From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad-unstable: 2022-06-21 -> 2022-09-18
Date: Fri, 23 Sep 2022 08:51:00 +0000
Message-ID: <191887.r1118119236@nixpkgs.nixlore.dev>
In-Reply-To: <191887@nixpkgs.nixlore.dev>
References: <191887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191887#pullrequestreview-1118119236
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed for `kicad-unstable-small`

Result of `nixpkgs-review pr 191887` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- kicad-unstable-small

  3 packages built:

- kicad-small
- python310Packages.kicad
- python39Packages.kicad
```
In file included from /build/source/qa/schematic_utils/schematic_file_util.cpp:32:
/build/source/eeschema/sch_plugins/kicad/sch_sexpr_parser.h:36:10: fatal error: schematic_lexer.h: No such file or directory
   36 | #include <schematic_lexer.h>
      |          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
```
