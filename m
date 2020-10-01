From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Archive the nixpkgs-channels repository
Date: Thu, 01 Oct 2020 11:10:56 +0000
Message-ID: <99257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99257
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A while ago we added the channel branches (`nixos-*` etc.) to the nixpkgs repository, so nixpkgs-channels is no longer necessary. However it still exists, which confuses people. I propose to archive it. Thus existing references will still work but we won't add new channels to it.

Concretely:

* In the channel mirroring script, stop mirroring NixOS >= 20.09. (Also delete the nixos-20.09 branches in nixpkgs-channels. It's not released yet so we can do that.)
* Once we stop updating NixOS < 20.09, archive the nixpkgs-channel repo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99257
