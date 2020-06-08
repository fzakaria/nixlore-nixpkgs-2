From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clementine stopped functioning
Date: Mon, 08 Jun 2020 10:11:03 +0000
Message-ID: <89792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89792
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since some day, clementine refuse to work. I bisected the error to the commit 247b54688976d7220889f2207e1b92fb17759d53 .

The error message in the terminal is:
    realloc(): invalid pointer
    fish : Tâche , './result/bin/clementine' terminée par le signal SIGABRT (Abandon)

**To Reproduce**
go to a nixpkgs git tree
`git checkout 247b54688976d7220889f2207e1b92fb17759d53`
`nix-build . -A pkgs.clementine`
`./result/bin/clementine`

**Expected behavior**
clementine start as expected

**Notify maintainers**

@ttuegel
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.09pre228245.bfcead18cda (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre228439.c9057b3751a"`
 - channels(marius): `"home-manager, mariusnur"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.clementine
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89792
