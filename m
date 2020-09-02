From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/manual: add pkg to the lexical scope of opengl.extraPackages
Date: Wed, 02 Sep 2020 15:52:55 +0000
Message-ID: <96960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96960
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Code snippet does not work when just adding to a configuration without a supporting `with pkgs;`

###### Things done

Small documentation change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96960
base-commit: 259aaf6abf7c478702fe3e8be1473ab6c045eaa2
