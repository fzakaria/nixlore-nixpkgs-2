From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: no need to eval makeWrapper
Date: Wed, 02 Feb 2022 11:10:47 +0000
Message-ID: <157835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157835
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In #147557, it turned out that the change for chromium doesn't work because it evals makeWrapper. This doesn't seem to be necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157835
base-commit: 66f83c86fba15b13b2c38fd033b55bf8dabd3c67
