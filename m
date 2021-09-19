From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nvidia=5Fx11:_470.57.02_=E2=86=92_470.63.01_(backpo?= =?utf-8?q?rt_to_release-21.05)?=
Date: Sun, 19 Sep 2021 22:17:04 +0000
Message-ID: <138586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138586
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This cherry-picks the commit

    nvidia_x11: 470.57.02 → 470.63.01

to allow builds with `linuxPackages_latest`. Fixes #137507.

Should be tested somewhat before merge, hence draft.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138586
base-commit: 038f11b863040bb18ac5d2b29f1f451816de5591
