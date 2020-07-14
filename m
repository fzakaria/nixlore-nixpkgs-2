From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tor-browser: disable hardening by default
Date: Tue, 14 Jul 2020 21:39:31 +0000
Message-ID: <93154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93154
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to cause crashes with certain tabs.
relevant issue: https://github.com/NixOS/nixpkgs/issues/86356

###### Motivation for this change

fix https://github.com/NixOS/nixpkgs/issues/86356

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93154
base-commit: f0cfc7eba9000149bba410cc5753070ee8d3b2f8
