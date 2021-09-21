From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport staging-21.05] gd: 2.3.0 -> 2.3.3"
Date: Tue, 21 Sep 2021 23:33:08 +0000
Message-ID: <138851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138851
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#138557

Looks like this breaks some php versions: https://github.com/NixOS/nixpkgs/pull/138417#issuecomment-924456709

I think the answer will be to bump to 2.3.2 instead and patch from there, but for now I'd like to revert this before it hits release and breaks things for people.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138851
base-commit: e872581176919f4072cba11825417cf8a1f2ee6a
