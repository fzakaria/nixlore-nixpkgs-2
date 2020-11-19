From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: password-store forces to use dmenu.
Date: Thu, 19 Nov 2020 07:29:14 +0000
Message-ID: <104249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104249
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pass/default.nix#L15-L17

Dmenu must be a dependency with x11support here, but someone who use xmonad or other tools won't want this. Could it seperate to a different package like rofi-pass?

**Notify maintainers**
cc: @lovek323 @fpletz  @tadfisher @globin @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104249
