From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mark failing to build packages in 20.09 as broken
Date: Fri, 09 Oct 2020 21:47:55 +0000
Message-ID: <100111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100111
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As Per ZERO Hydra Failure #80379, we're supposed to mark every package that fails to build on the stable branch as broken. People can backport fixes to unbreak packages after we cut the final release. This is best done all at once semi-automatically, so this will be a task for @NixOS/nixos-release-managers  to perform when they are about to cut the final release. (in a PR please :exclamation: )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100111
