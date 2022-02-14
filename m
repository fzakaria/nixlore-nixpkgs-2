From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] Python updates 2022-02-15
Date: Mon, 14 Feb 2022 23:34:08 +0000
Message-ID: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cycle is about creating a cheap baseline evaluation for the expected setuptools breakage to have a comparison against master.

https://hydra.nixos.org/eval/1744066

In the meantime it has been rebased and retargeted onto staging.

This is closely related to https://github.com/NixOS/nixpkgs/issues/155516 and we will start updating or removing packages that rely on this feature.

Previous python-unstable: #154969

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160067
base-commit: 3bb7f98d2b267326fe2111587170176167ef4d74
