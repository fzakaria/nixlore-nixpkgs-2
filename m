From: "pghvlaans" <pghvlaans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libva-minimal-1.8.3: build failure
Date: Tue, 07 Jun 2022 07:05:39 +0000
Message-ID: <176673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176673
X-GitHub-Login: pghvlaans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *libva-minimal-1.8.3*
`nix-build /nix/store/8s57pr9j16gadkvxgqxwrn996bm1cq2s-libva-minimal-1.8.3.drv`


### Build log
```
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
Can't exec "/bin/sh": No such file or directory at /nix/store/m8qg2a69mda3amfmyg8ri6l4r5siwixs-autoconf-2.71/share/autoconf/Autom4te/FileUtils.pm line 275.
autoreconf: error: aclocal failed with exit status: 2
```

### Additional context
I was trying to install `steam`, and later `wpsoffice`

### Notify maintainers
@SuperSandro2000 (sorry, forgot the first time)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.119, Slackware, 15.0, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixpkgs"`
 - channels(pghvlaans): `"nixpkgs"`
 - nixpkgs: `/home/pghvlaans/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176673
