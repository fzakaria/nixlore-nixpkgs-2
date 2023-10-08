From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: add typst
Date: Sun, 08 Oct 2023 23:59:26 +0000
Message-ID: <259341.c1752198016@nixpkgs.nixlore.dev>
In-Reply-To: <259341@nixpkgs.nixlore.dev>
References: <259341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259341#issuecomment-1752198016
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build and breaks `tree-sitter.allGrammers`.
```
copying path '/nix/store/0wmfpsr1m6fvxxmh1p19bpasywd091rs-tree-sitter-typst-b8f3ac3' from 'https://cache.nixos.org'...
unpacking sources
unpacking source archive /nix/store/0wmfpsr1m6fvxxmh1p19bpasywd091rs-tree-sitter-typst-b8f3ac3
source root is tree-sitter-typst-b8f3ac3
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
src/scanner.c:1:10: fatal error: tree_sitter/parser.h: No such file or directory
    1 | #include <tree_sitter/parser.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
