From: "photonsphere-org" <photonsphere-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anbox local-/bin/sh: git: not found
Date: Sat, 03 Jul 2021 11:22:57 +0000
Message-ID: <129118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129118
X-GitHub-Login: photonsphere-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to print anbox version results in git not found message (but git is installed, as indicated by the which command):

```sh
$ anbox version
anbox local-/bin/sh: git: not found

$ which git
/run/current-system/sw/bin/git
```

Anbox is installed via `virtualisation.anbox.enable = true;` in `configuration.nix` and works fine.

# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129118
