From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unison: drop gtk2 support
Date: Sun, 16 Jan 2022 01:22:26 +0000
Message-ID: <155169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155169
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `unison` package (the old one, not the programming language) still depends on `lablgtk`, which is about to be removed. We probably need to disable GUI support for now. Upstream also has a Gtk3 WIP, of which I don't know how usable it is yet.

CC @viric @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155169
