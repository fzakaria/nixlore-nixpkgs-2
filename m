From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update vscode and vscode ms-python.python extension
Date: Sat, 06 Feb 2021 19:03:22 +0000
Message-ID: <112183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112183
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried upgrading the vscode ms-python.python extension in my local nixpkgs branch, and quickly got in over my head.

1. `ms-python.python` now requires `ms-toolsai.jupyter`
2.  I'm not sure how `propagatedBuildInputs` works with vscode extensions. Simply adding `propagatedBuildInputs` didn't work.
2. `ms-toolsai.jupyter` seems to only work on vscode 1.52.1 with the cmdline argument `--enable-proposed-api jupyter`, but this is not required if you upgrade to vscode to 1.53.0.

Probably @jraygauthier @eadwu  @Synthetica9 have much better ways to solve this, so I'm just going to open and then close this PR to keep a record of those steps, but I assume someone will come up with a better series of steps for actually merging into nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112183
base-commit: f11c4708da19f1ce7af7d4a55fc6b5db81c7e958
