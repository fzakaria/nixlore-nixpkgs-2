From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Sat, 24 Sep 2022 17:43:58 +0000
Message-ID: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit c2b898da762 removed the mechanism; now it's replaced by a different one with higher limit of $(nproc) * 2.

Unfortunately there's no good mechanism how to override it from outside like `--cores` or `--max-jobs`, but at least the new limit should be high enough to avoid the previous downsides.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192799
base-commit: 0c43a2e07ba1c340f75bd617288ae7edfab29721
