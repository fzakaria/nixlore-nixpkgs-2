From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password: add shell completion
Date: Sun, 01 Nov 2020 00:47:57 +0000
Message-ID: <102268.c720008901@nixpkgs.nixlore.dev>
In-Reply-To: <102268@nixpkgs.nixlore.dev>
References: <102268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102268#issuecomment-720008901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102268` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- _1password

🤔
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
24585 blocks
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
no Makefile, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
patching script interpreter paths in /nix/store/85w4a485drlwirx5s4ai2wp5znj9sgvh-1password-1.7.0
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
1.7.0
@nix { "action": "setPhase", "phase": "postInstall" }
postInstall
install: skipping file '/dev/fd/63', as it was replaced while being copied
```
