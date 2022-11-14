From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.7.0 -> 1.8.0
Date: Mon, 14 Nov 2022 20:43:10 +0000
Message-ID: <201227.c1314355567@nixpkgs.nixlore.dev>
In-Reply-To: <201227@nixpkgs.nixlore.dev>
References: <201227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201227#issuecomment-1314355567
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, my issue has been using nix 2.8.1 and having sandbox enabled, as been pointed out by winterqt.
After upgrading nix to 2.11.0 I got a bit further but run into a different error now.

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/nf33wnzcpf3jll4jpd3xyghi4dhd1isa-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
go: downloading github.com/urfave/cli/v2 v2.19.2
go: downloading github.com/fatih/color v1.13.0
go: downloading github.com/stretchr/testify v1.7.0
go: downloading github.com/mattn/go-isatty v0.0.16
go: downloading github.com/mattn/go-colorable v0.1.13
go: downloading github.com/davecgh/go-spew v1.1.1
go: downloading github.com/pmezard/go-difflib v1.0.0
go: downloading github.com/stretchr/objx v0.3.0
go: downloading gopkg.in/yaml.v3 v3.0.1
go: downloading golang.org/x/sys v0.0.0-20221013171732-95e765b1cc43
go: downloading github.com/xrash/smetrics v0.0.0-20201216005158-039620a65673
go: downloading github.com/cpuguy83/go-md2man/v2 v2.0.2
go: downloading github.com/russross/blackfriday/v2 v2.1.0
github.com/hekmekk/git-team/src/shared/completion tested by
        github.com/hekmekk/git-team/src/shared/completion.test imports
        github.com/hekmekk/git-team/mocks/shared/gitconfig/interface: no required module provides package github.com/hekmekk/git-team/mocks/shared/gitconfig/interface; to add it:
        go get github.com/hekmekk/git-team/mocks/shared/gitconfig/interface

```

Testing and building without nix works fine🤔
