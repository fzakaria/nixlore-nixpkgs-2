From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.afdko: fix build against fonttols-4.28
Date: Mon, 31 Jan 2022 09:22:03 +0000
Message-ID: <157493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157493
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change afdko fails to build in `staging` as:

    $ nix build -f . python3Packages.afdko
    ...
    python3.9-afdko> AttributeError: 'Options' object has no attribute 'allowVID'

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157493
base-commit: d6f7a38ad3d1b71bbe319348856f560d6cbad334
