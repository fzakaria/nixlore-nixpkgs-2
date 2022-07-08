From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i18n.inputMethod.enabled has a confusing type
Date: Fri, 08 Jul 2022 07:39:42 +0000
Message-ID: <180654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180654
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was expecting the type to be a simple `true` or `false`. Would it make sense splitting this into  `i18n.inputMethod.enabled`, and `i18n.inputMethod.engine`?

https://github.com/NixOS/nixpkgs/blob/316b762afdb9e142a803f29c49a88b4a47db80ee/nixos/modules/i18n/input-method/default.nix#L31-L52

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180654
