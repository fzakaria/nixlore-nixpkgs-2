From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Sat, 03 Apr 2021 09:31:18 +0000
Message-ID: <118232.c812840389@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#issuecomment-812840389
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please exclude [fuzzy-app-search](https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/gnome-3/extensions/fuzzy-app-search), it has a patch which is needed for it to work.

---

**Edit:** [arcmenu](https://github.com/NixOS/nixpkgs/tree/master/pkgs/desktops/gnome-3/extensions/arcmenu) needs a patch as well, maybe exclude the ones which have patches or other special dependencies.
