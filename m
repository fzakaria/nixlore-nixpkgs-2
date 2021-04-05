From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.hetzner: 0.8.2 -> 0.8.3
Date: Mon, 05 Apr 2021 16:13:04 +0000
Message-ID: <118608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118608
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent changes in the Hetzner Robot API have removed a few obsolete fields which version 0.8.2 was still referencing and which is now fixed in version 0.8.3.

Due to a misunderstanding on my side I haven't updated to version 0.8.3 in nixpkgs yet, which resulted in this delay.

This fixes the NixOps Hetzner backend.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118608
base-commit: 3d1a7716d7f1fccbd7d30ab3b2ed3db831f43bde
