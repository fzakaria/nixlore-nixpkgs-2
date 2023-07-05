From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/tests: invalidate hashes
Date: Wed, 05 Jul 2023 09:33:56 +0000
Message-ID: <241645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241645
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the current bash hash present in the nixpkgs tree makes Nix detect bash as a runtime dependency of nixpkgs, which in turn messes up `fetchFromGitHub` due to https://github.com/NixOS/nix/issues/6660

cc. @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241645
base-commit: 8fa6417e9ffc1927608b2e3c098d12160a803553
