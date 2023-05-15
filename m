From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] timetagger: Fix main script
Date: Mon, 15 May 2023 13:51:45 +0000
Message-ID: <232049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232049
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package did not work anymore because the file `run.py` did not exist anymore.
This patch fixes the package to the use the default __main__.py from the timetagger project.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232049
base-commit: 93518bbd3d14a30cbba5d74c64e1ef0f62d4e910
