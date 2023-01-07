From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: Option to fetch only specific submodules
Date: Sat, 07 Jan 2023 20:17:12 +0000
Message-ID: <209555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209555
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many projects require submodules in order to be built, which is why `fetchgit` has the `fetchSubmodules` option to fetch them all. However, you are forced to fetch all of them: many projects also vendor dependencies that can be easily replaced by the ones managed by the package manager, or OS specific dependencies (for example needed only on Windows), meaning that there is going to be wasted bandwidth and storage on these submodules.
I'm requesting for an option to fetch only specific submodules.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209555
