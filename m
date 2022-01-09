From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suid wrapper architecture should be documented
Date: Sun, 09 Jan 2022 11:51:53 +0000
Message-ID: <154128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154128
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People are often confused about some binaries only working as root.

This is because Nix (rightfully) doesn't ship suid binaries in the Nix store, but all that is handled through the `security.wrappers` infrastructure. We should document that more cleanly somewhere, so people searching for suid in the docs can find an explanation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154128
