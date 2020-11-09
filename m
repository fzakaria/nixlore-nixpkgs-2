From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker: Fix broken pipe on docker layer creation
Date: Mon, 09 Nov 2020 11:14:02 +0000
Message-ID: <103200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103200
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `-p` to the `tee` command to avoid exiting on breaking pipe due to tarsum finishing before tar while creating docker layers.

(cherry picked from commit 24c5059468026eb8df4c77e98192567378656bc3)

Backport of https://github.com/NixOS/nixpkgs/pull/101403 into 20.09

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103200
base-commit: d12178b1c4a6ef1232c8c677573ba9db204e66ff
