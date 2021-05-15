From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20210503_6d2553a -> pre20210513_340f831
Date: Sat, 15 May 2021 07:14:48 +0000
Message-ID: <122794.c841614032@nixpkgs.nixlore.dev>
In-Reply-To: <122794@nixpkgs.nixlore.dev>
References: <122794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122794#issuecomment-841614032
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the logs
```
[nix-shell:~/.cache/nixpkgs-review/pr-122794-1]$ nix log /nix/store/5n9ggfkippkbh54xdzvln86inms10pml-nix-2.4pre20210503_6d2553a.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6fr2lqjdk7lppcrjy4g54d7vad7j24yw-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/k3fkwz8xadhdir51cqwnyb4xl4cb0znq-8c7e043de2f673bc355d83f1e873baa93f30be62.patch
patching file src/libstore/derived-path.cc
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
...skipping...
    + grep -q 'item.*attrPath="foo".*name="dependencies-top"' /private/tmp/nix-build-nix-2.4pre20210503_6d
    + nix-env -i dependencies-top
    installing 'dependencies-top'
    building '/private/tmp/nix-build-nix-2.4pre20210503_6d2553a.drv-0/nix-test/tests/nix-channel/store/zip
    + '[' -e /private/tmp/nix-build-nix-2.4pre20210503_6d2553a.drv-0/nix-test/tests/nix-channel/test-home/
    + clearProfiles
    + profiles=/private/tmp/nix-build-nix-2.4pre20210503_6d2553a.drv-0/nix-test/tests/nix-channel/var/nix/
    + rm -rf /private/tmp/nix-build-nix-2.4pre20210503_6d2553a.drv-0/nix-test/tests/nix-channel/var/nix/pr
    + rm -f /private/tmp/nix-build-nix-2.4pre20210503_6d2553a.drv-0/nix-test/tests/nix-channel/test-home/.
    + nix-channel --add file:///private/tmp/nix-build-nix-2.4pre20210503_6d2553a.drv-0/nix-test/tests/nix-
    + nix-channel --update
    error: value is the built-in function 'import' while a set was expected
    error: program '/nix/store/g2g2cck16l57pb0r5kwlgacx8dfl7cpm-nix-2.4pre20210503_6d2553a/bin/nix-build'
make: *** [mk/lib.mk:106: tests/nix-channel.sh.test] Error 1
```
