From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk{11,12,13,14}: disable JavaFX by default
Date: Thu, 01 Dec 2022 22:34:08 +0000
Message-ID: <203958.c1334532852@nixpkgs.nixlore.dev>
In-Reply-To: <203958@nixpkgs.nixlore.dev>
References: <203958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203958#issuecomment-1334532852
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203958` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- frostwire

  7 packages failed to build:

- eclipse-mat
- mathematica
- mathematica-cuda
- mathematica10
- mathematica11
- mathematica9
- portfolio

  37 packages built:

- apache-directory-server
- charles (charles4)
- codeql
- conduktor
- cytoscape
- eclair
- erlang_javac
- erlang_odbc_javac
- fastddsgen
- fiji
- freeplane
- gradle_5
- gradle_6
- gremlin-console
- gremlin-server
- igv
- irpf
- janusgraph
- jd-gui
- jdk11 (openjdk11)
- jprofiler
- keystore-explorer
- ma1sd
- neo4j
- nzbhydra2
- pdfsam-basic
- pdfstudio2021
- pdfstudioviewer
- python310Packages.adb-enhanced
- python39Packages.adb-enhanced
- scenebuilder
- scenic-view
- shattered-pixel-dungeon
- smartgithg
- soapui
- stm32cubemx
- weka

- `mathematica*` uses `requireFile` to build and I don't want to bother to download the binary
- `eclipse-mat` and `portfolio` are failing because of `webkitgtk`, but my machine doesn't have enough memory to build it successfully

So I think it is ready to merge.
