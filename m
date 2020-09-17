From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus emoji picker
Date: Thu, 17 Sep 2020 07:12:14 +0000
Message-ID: <98148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98148
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in my config:
```nix
{
  i18n.inputMethod.enabled = "ibus";
  i18n.inputMethod.ibus.engines = with pkgs.ibus-engines; [
    typing-booster
    uniemoji
  ];
}
```

When I use the ctrl-shift-e shortcut, it behaves very erratically, doesn't show a dropdown, laggy etc. When I use the uniemoji input method, everything is fine.

cc @ericsagnes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98148
