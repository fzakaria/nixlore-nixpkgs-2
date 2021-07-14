From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Revert google-fonts update to unstable, fixing Inconsolata
Date: Wed, 14 Jul 2021 18:44:37 +0000
Message-ID: <130209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130209
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

An update to an unstable version of `google-fonts` broke the `Inconsolata` monospace font in programs that use xft such as urxvt. This PR reverts some recent `google-fonts` commits back to the stable version.

See:

https://github.com/googlefonts/Inconsolata/issues/42
https://discourse.nixos.org/t/how-to-fix-broken-inconsolata-font-in-urxvt-on-21-05/13437

cc @jakubgs  @06kellyjac @petabyteboy @tu-maurice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130209
base-commit: 0a908ddaccbdada9a985f27d1e48a059454966cc
