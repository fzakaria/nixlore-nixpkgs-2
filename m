From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] recoll: use wrapProgram to set $PATH for recoll, recollindex
Date: Wed, 07 Jun 2023 19:57:53 +0000
Message-ID: <236509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236509
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Many recoll filters assume that $PATH contains all their dependencies.  Our current patching approach is a game of whack-a-mole, and while we will continue trying to play it we ought to set the $PATH as well.

This commit eliminates a huge number of extraneous error messages from recoll's log, making it easier to see the remaining ones which really matter.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236509
base-commit: 24b367c1eee86d84b45c7af7fb4e91ebfd2a578a
