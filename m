From: "abvbv" <abvbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use different repo for ankisyncd
Date: Thu, 24 Dec 2020 09:37:31 +0000
Message-ID: <107526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107526
X-GitHub-Login: abvbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

Currently ankisyncd [package](https://github.com/NixOS/nixpkgs/blob/e9158eca70ae59e73fae23be5d13d3fa0cfc78b4/pkgs/servers/ankisyncd/default.nix) uses [tsudoko/anki-sync-server](https://github.com/tsudoko/anki-sync-server) repository (latest version 2.1.0), but there's another more active repo [ankicommunity/anki-sync-server](https://github.com/ankicommunity/anki-sync-server). It doesn't have a tagged version, so I'm not sure what to do now.

There's [an issue](https://github.com/ankicommunity/anki-sync-server/issues/42) addressing the version problem. @VikashKothary or @AntonOfTheWoods plan to release version 2.2.0.

`nix search` name: ankisyncd
current version: https://github.com/tsudoko/anki-sync-server/tree/2.1.0
desired version: https://github.com/ankicommunity/anki-sync-server

maintainers: @matt-snider

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107526
