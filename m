From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/binfmt.nix: fix running commands in binfmt
Date: Thu, 31 Dec 2020 19:34:59 +0000
Message-ID: <108072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108072
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow arguments in binfmt, we need to put the command in a shell
script. This uses exec to run the binfmt interpreter.

Fixes #90683

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108072
base-commit: 30ec6cf329bc18c10942e814390fbdfebc645c4b
