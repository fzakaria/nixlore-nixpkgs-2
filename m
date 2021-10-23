From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] diffoscope: enable all available tools
Date: Sat, 23 Oct 2021 00:32:58 +0000
Message-ID: <142612.c950027113@nixpkgs.nixlore.dev>
In-Reply-To: <142612@nixpkgs.nixlore.dev>
References: <142612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142612#issuecomment-950027113
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142612` at 3da71c4e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- invoice2data

  1 package skipped due to time constraints:

- setzer

  24 packages built successfully:

- diffoscope
- enjarify
- kmymoney
- ocrmypdf (python39Packages.ocrmypdf)
- oggvideotools
- paperless-ng
- pdfminer (python39Packages.pdfminer)
- procyon
- python38Packages.extractcode
- python38Packages.ocrmypdf
- python38Packages.pdfminer
- python38Packages.pdfx
- python38Packages.scancode-toolkit
- python38Packages.typecode
- python38Packages.weboob
- python38Packages.woob
- python39Packages.extractcode
- python39Packages.pdfx
- python39Packages.scancode-toolkit
- python39Packages.typecode
- python39Packages.weboob
- python39Packages.woob
- visidata
- xmlbeans

  5 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/enjarify/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/procyon/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/xmlbeans/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'java ' doesn't match anything in file 'bin/_setlib'
Near pkgs/tools/misc/xmlbeans/default.nix:33:0:
```
   |
33 |     description = "Java library for accessing XML by binding it to Java types";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/misc/diffoscope/default.nix:22:5:
```
   |
22 |     ./ignore_links.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 142612` at 3da71c4e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- invoice2data

  1 package skipped due to time constraints:

- setzer

  19 packages built successfully:

- kmymoney
- ocrmypdf (python39Packages.ocrmypdf)
- paperless-ng
- pdfminer (python39Packages.pdfminer)
- python38Packages.extractcode
- python38Packages.ocrmypdf
- python38Packages.pdfminer
- python38Packages.pdfx
- python38Packages.scancode-toolkit
- python38Packages.typecode
- python38Packages.weboob
- python38Packages.woob
- python39Packages.extractcode
- python39Packages.pdfx
- python39Packages.scancode-toolkit
- python39Packages.typecode
- python39Packages.weboob
- python39Packages.woob
- visidata
