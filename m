From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dwarf-therapist: restrict platforms to x86
Date: Wed, 16 Nov 2022 11:00:46 +0000
Message-ID: <201478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201478
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid trying to build for aarch64 on Hydra. Dwarf Fortress only runs on x86.

ZHF: #199919

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201478
base-commit: d7847617d191b3692b72d87d204f46c721b01b78
