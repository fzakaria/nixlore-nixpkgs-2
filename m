From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Roundcube: add larry skin
Date: Thu, 16 Mar 2023 08:34:18 +0000
Message-ID: <221445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221445
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I add larry theme for roundcube?
This variant will not work, since the skin must be installed in the `./skins/` folder:
```
  pkgs.roundcube.withPlugins (plugins: [ plugins.larry ]);
```
Source - https://github.com/roundcube/larry

cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221445
