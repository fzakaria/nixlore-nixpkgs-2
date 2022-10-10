From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] writers.writeFish: avoid loading user config files
Date: Mon, 10 Oct 2022 21:16:34 +0000
Message-ID: <195421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195421
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the Fish interpreter ignore user configuration files.
This was not desirable for running scripts, especially system ones.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195421
base-commit: bb49ddebc9d706d122a63fb16b5f6867feb11570
