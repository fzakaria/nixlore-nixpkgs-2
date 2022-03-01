From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: why Sandboxing is not working on your platform nixos,and it doesn't matter,right ?
Date: Tue, 01 Mar 2022 14:51:16 +0000
Message-ID: <162377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162377
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fhs-chrootenv:prehonor@prehonor:~/.opam/4.13.1/.opam-switch/build/ocaml-base-compiler.4.13.1$ opam init --reinit -ni
No configuration file found, using built-in defaults.
Checking for available remotes: rsync and local, git, mercurial, darcs. Perfect!
[ERROR] Sandboxing is not working on your platform nixos:
        "~/.opam/opam-init/hooks/sandbox.sh build sh -c echo SUCCESS >$TMPDIR/opam-sandbox-check-out && cat
        $TMPDIR/opam-sandbox-check-out; rm -f $TMPDIR/opam-sandbox-check-out" exited with code 1 "bwrap: execvp sh: No such file or
        directory"
Do you want to disable it?  Note that this will result in less secure package builds, so please ensure that you have some other
isolation mechanisms in place (such as running within a container or virtual machine). [y/N] N

<><> Updating repositories ><><><><><><><><><><><><><><><><><><><><><><><><><><>

[default] no changes from https://opam.ocaml.org

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162377
