From: "jfaure" <jfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cangjie input with fcitx5
Date: Sun, 29 Aug 2021 19:07:17 +0000
Message-ID: <136117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136117
X-GitHub-Login: jfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get access to cangjie with no luck, none of these options seem to have any effect:
```
    inputMethod = {
      enabled = "fcitx5";
      fcitx.engines = with pkgs.fcitx-engines; [ fcitx5-table-extra chinese-addons table-extra ];
      fcitx5.addons = with pkgs; [ fcitx5-table-extra fcitx5-rime fcitx5-table-extra ];
    };
```
I would expect to find the extra input methods in the fcitx5 settings.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136117
