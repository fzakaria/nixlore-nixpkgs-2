From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/fontconfig: remove binding "same" from default fonts alias
Date: Sun, 12 Jun 2022 14:43:41 +0000
Message-ID: <177411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177411
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Is hard to overwrite default font from user config while system uses "same" binding. Forcing user bind "strong" to take priority.

`As far as I can tell, the "same" binding is meant to be a substitution rule: if you want to make, say, "DjvU Sns" actually use "DejaVu Sans".  It does not feel right to use it for the generic sans, sans-serif, and monospace families.`

As discussed here: https://lists.sr.ht/~protesilaos/dotfiles/%3C87h75k1s0z.fsf%40nadanix.com%3E

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177411
base-commit: 914ef51ffa88d9b386c71bdc88bffc5273c08ada
