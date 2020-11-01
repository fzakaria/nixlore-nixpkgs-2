From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/activation: expose activation scripts
Date: Sun, 01 Nov 2020 05:22:48 +0000
Message-ID: <102320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102320
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, you can't access the activation scripts once they've been set (try eval --json config.system.activationScripts). This makes them accessible, in a non-breaking way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102320
base-commit: 26d3fbf21563c52f124551eb60dec5ea17ade8fa
