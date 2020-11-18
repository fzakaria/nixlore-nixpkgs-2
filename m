From: "FrancisRussell" <FrancisRussell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] glfw 3.3.1 -> 3.3.2
Date: Wed, 18 Nov 2020 20:59:46 +0000
Message-ID: <104207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104207
X-GitHub-Login: FrancisRussell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GLFW 3.3.1 contains the issue https://github.com/glfw/glfw/issues/1620 which is considered by one of the GLFW devs to be pretty significant  (https://github.com/glfw/glfw/issues/1620#issuecomment-573433733). This is fixed in 3.3.2 by commit https://github.com/glfw/glfw/commit/fbe8ae993c3dfbee5a21d265b351474b284be816.

###### Things done

`git cherry-pick -x ebb3d1a9a49b1b5b3eac8911b7eb3bd48870098a`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104207
base-commit: f05c380a51daee53ac2edb0bac2fd5f1774e977a
