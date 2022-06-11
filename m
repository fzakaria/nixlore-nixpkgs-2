From: "pghvlaans" <pghvlaans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva-minimal-1.8.3: build failure
Date: Sat, 11 Jun 2022 11:44:17 +0000
Message-ID: <176673.c1152905035@nixpkgs.nixlore.dev>
In-Reply-To: <176673@nixpkgs.nixlore.dev>
References: <176673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176673#issuecomment-1152905035
X-GitHub-Login: pghvlaans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried again on the new commit: `nix-env -iA nixpkgs.steam`. The log of the failed build is below.

````
[pghvlaans@ambiorix] ~ $ nix log /nix/store/8s57pr9j16gadkvxgqxwrn996bm1cq2s-libva-minimal-1.8.3.drv 
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/rnjfs2snrhqifr5z2337qzjh021x68sv-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4 ${ACLOCAL_FLAGS}
Can't exec "/bin/sh": No such file or directory at /nix/store/m8qg2a69mda3amfmyg8ri6l4r5siwixs-aut>
autoreconf: error: aclocal failed with exit status: 2
````

Is there anything more specific that would be helpful?
