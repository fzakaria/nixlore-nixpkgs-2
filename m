From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ocamlPackages.letsencrypt: 0.2.5 -> 0.3.0"
Date: Sun, 25 Jul 2021 13:47:26 +0000
Message-ID: <131480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131480
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#131333. `ocamlPackages.paf` hasn't yet been adjusted to `letsencrypt` 0.3.0.

It seems it has been upstream <https://github.com/dinosaure/paf-le-chien/pull/33>, but no new release. The change also seems too substantial to be a non breaking patch to apply.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131480
base-commit: beb353c7765ad6ea632acccb26f0d63c8c12d06b
