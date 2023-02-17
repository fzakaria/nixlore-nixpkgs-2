From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.pelican: fix building default template
Date: Fri, 17 Feb 2023 23:19:34 +0000
Message-ID: <216882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the files where copied from the nix store with the wrong permissions and the default template failed to build.

https://github.com/getpelican/pelican/issues/1463
https://github.com/getpelican/pelican/pull/3101

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216882
base-commit: 270de46da665638e4b3769e67eef0f0e9ecfa398
