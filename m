From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tiger-/tightvnc depend on unfree font
Date: Sun, 13 Jun 2021 14:12:11 +0000
Message-ID: <126754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126754
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fontbhlucidatypewriter75dpi` is unfree (though mistakenly not marked as redistributable) and tiger- and tightvnc explicitly depend on it.

Does it *have* to be that font or can it be substituted with a free alternative @viric? I don't use the server part of those tools, so I can't test their functionality.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126754
