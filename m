From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3s: 1.23.4+k3s1 -> 1.23.5+k3s1
Date: Tue, 12 Apr 2022 16:52:42 +0000
Message-ID: <168390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168390
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

k3s: 1.23.4+k3s1 -> 1.23.5+k3s1

@euank On this release, `scripts/package-cli` patch broke the automatic update process, so I'm replacing the git patch with `substituteInPlace`, to avoid the case of changes in `scripts/package-cli` breaking the upgrade process. The keywords being replaced here seems safe enough. Seemed a better tradeoff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168390
base-commit: 1e6c5832a386011a206687f3d9bc4a9fa685bd02
