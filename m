From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-node-exporter: Remove backslashes in ExecStart script
Date: Thu, 30 Dec 2021 12:43:04 +0000
Message-ID: <152692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152692
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to 41c6d7adfcad4ed4fc6f22140ab6c4285348d89c and
https://github.com/NixOS/nixpkgs/issues/63533 having backslashes
prevents systemd from successfully parsing the unit file and therefore
results in prometheus-node-exporter not starting.

This patch removes the backslashes from the ExecStart script.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152692
base-commit: c1792db42df222b0ec570bd774488f48aa0c91b1
