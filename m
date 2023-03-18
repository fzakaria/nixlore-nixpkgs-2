From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] passage: add missing dependency on tree(1)
Date: Sat, 18 Mar 2023 01:50:47 +0000
Message-ID: <221746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221746
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency on tree(1) is used to pretty-print list of all stored passwords.
Techically, is not needed to fetch or store password by its name, but without
it "passage" without arguments would print error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221746
base-commit: ebe3069f17c2372343f43caea336603ebca1e615
