From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Calckey
Date: Mon, 20 Feb 2023 00:03:03 +0000
Message-ID: <217248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217248
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Calckey is based off of Misskey, a powerful microblogging server on ActivityPub with features such as emoji reactions, a customizable web UI, rich chatting, and much more!

Calckey adds many quality of life changes and bug fixes for users and instance admins alike.


**Metadata**

* homepage URL: https://i.calckey.cloud/@calckey
* source URL: https://codeberg.org/calckey/calckey
* license: AGPLv3
* platforms: unix, linux, mac, windows


I tried packaging myself, but pnpm2nix being ummaintained made it difficult, as calckey uses that.

For configuration, nix pkg should write to .config/default.yml
and allow custom assets into the custom/ directory :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217248
