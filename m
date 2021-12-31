From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update-source-version: fix error message wording
Date: Fri, 31 Dec 2021 23:23:05 +0000
Message-ID: <153009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153009
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change:
    update-source-version: error: Couldn't figure out where out where to patch in new version in
After the change:
    update-source-version: error: Couldn't figure out a pattern in .nix to patch in new version in

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153009
base-commit: 796af3ddba8c3b045b79332a39eae92f24efc277
