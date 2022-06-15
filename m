From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: default config's `services.xserver.xkbOptions` is invalid
Date: Wed, 15 Jun 2022 22:47:37 +0000
Message-ID: <177811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177811
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is just blatantly invalid syntax, at least as far as I know:

https://github.com/NixOS/nixpkgs/blob/199933efdf5945792f149253256e983f0643cddb/nixos/modules/installer/tools/tools.nix#L161-L164

the correct format for the option is a comma-separated string.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177811
