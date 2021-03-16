From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Git 2.31.0 maintenance support
Date: Tue, 16 Mar 2021 12:10:44 +0000
Message-ID: <116512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116512
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Git version `2.31.0` has a new feature called [maintenance](https://github.blog/2021-03-15-highlights-from-git-2-31/#introducing-git-maintenance). Add a Nix module that starts a systemd service that run `git maintenance ...` on configured repositories.

## Technical details
- [Git maintenance doc](https://git-scm.com/docs/git-maintenance)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116512
