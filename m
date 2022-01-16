From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] resholve: work around nixpkgs aarch64-darwin issues
Date: Sun, 16 Jan 2022 18:28:57 +0000
Message-ID: <155251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155251
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are hopefully both just short-term workarounds.
- add an oil-dev patch to work around build failure documented in NixOS#154203
- override configargparse to disable tests and work around failure reported in NixOS#156807

The OfBorg results should clarify whether this works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/155251
base-commit: 945ec499041db73043f745fad3b2a3a01e826081
