From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geeqie: 1.7.3 -> 2.0.1 (take 2)
Date: Wed, 01 Mar 2023 11:05:24 +0000
Message-ID: <218975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218975
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version number was updated without the hash previously, so geeqie has not actually been updated since 1.7.2

Build system changed from configure to meson in 2.0, and our meson flags have auto_features=enable so we enable here a lot of features that were previously automatically disabled by configure.
It might make sense to disable some back, or provide options like other packages do.

###### Description of changes

Follow up of https://github.com/NixOS/nixpkgs/pull/186698

I didn't actually run any binary, @ju1m or someone else if you have time to test that'd be great!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218975
base-commit: 54b1d155046952c41c79bb0a7da834f52effe3b4
