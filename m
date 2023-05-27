From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Sat, 27 May 2023 16:37:13 +0000
Message-ID: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming convention <foo>Support seems to be more popular than enable<Foo> in
general, in case of systemd -- 59 to 34 as far as "git grep" concerned, so it
makes sense to unify flags under already dominant convention.

Merging such changes treewide is hard (ref: #177832), so here I follow
suggestion of @doronbehar and make one pull request per package affected.

Naturally, this is no-rebuild change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234463
base-commit: 15059a078b6dfc2ff05f9e85aa7357e54ab2f961
