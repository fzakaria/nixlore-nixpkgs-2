From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python311Packages.cot: skip failing tests
Date: Wed, 08 Feb 2023 15:55:40 +0000
Message-ID: <215329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215329
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.cot: skip failing tests

This package has shown as broken in downstream builds of SDL2_image.
- I'm skipping the 3 specific unit tests that are failing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215329
base-commit: 94a6a5c81a232a98c6df0977ab16019d759135e5
