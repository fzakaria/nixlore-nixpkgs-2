From: "alexeicolin" <alexeicolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: rust: fix syntax error in code snippet example for declarative overlay
Date: Sun, 17 Jan 2021 06:37:45 +0000
Message-ID: <109603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109603
X-GitHub-Login: alexeicolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In documentation, the suggested snipped for declaring Mozilla overlay
results in an error when pasted into shell.nix:

	error: syntax error, unexpected '=', expecting $end, at /.../shell.nix:2:9

Please close PR if I'm simply doing things wrong, because I am very new to Nix.

###### Things done

Suggesting a fix to the code snippet that worked for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109603
base-commit: 2fbc36f3d891c86ae34dc0414bc78e74e8911218
