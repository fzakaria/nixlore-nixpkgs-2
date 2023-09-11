From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pyopenssl: fix `postPatch`
Date: Mon, 11 Sep 2023 12:17:30 +0000
Message-ID: <254548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254548
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Add `-i` so that `sed` writes its output to the file.
Previously, the `sed` command was a no-op.`

### Discussion
This patch is currently not needed because the `cryptography` version in
nixpkgs matches the requirements, but it might be useful in the future.

cc @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254548
base-commit: 757197a9dfbe52b16b116b39ada02d4e4098b4af
