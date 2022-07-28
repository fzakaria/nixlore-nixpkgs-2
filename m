From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Make swraid optional
Date: Thu, 28 Jul 2022 13:18:07 +0000
Message-ID: <183314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a draft based on [some discussion](https://matrix.to/#/!PSmBFWNKoXmlQBzUQf:helsinki-systems.de/$BCknQ22raVC39s3l3GJz_9y0-VGj38CLtmUGfBR5TqY?via=nixos.org&via=matrix.org&via=helsinki-systems.de) in the Matrix room for systemd stage1.

cc @ElvishJerricco @ajs124 

###### Things done

- [x] Run swraid installer tests with both scripted and systemd stage-1
- [x] Write release notes (don't rely on people to use stateVersion correctly...)
- [x] ~~Apply the same to bcache too~~ let's do this in a later PR
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183314
base-commit: dffb79cc7254b581a1d8f25366c10cdce383dd78
