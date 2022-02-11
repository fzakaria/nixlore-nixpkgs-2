From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make tree-sitter grammar list extensible
Date: Fri, 11 Feb 2022 19:07:45 +0000
Message-ID: <159319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159319
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's not possible to modify the list of tree-sitter grammars through the usual extension mechanisms (e.g. overlays), so this makes it inconvenient to test out new grammars locally without upstreaming to Nixpkgs. A way to override or extend the list of grammars would be useful.

cc @figsoda @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159319
