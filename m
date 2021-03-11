From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mtd-utils: 2.1.1 -> 2.1.2 [fixes broken pkg]
Date: Thu, 11 Mar 2021 18:39:35 +0000
Message-ID: <115972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115972
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IGNORE THIS PR.

###### Motivation for this change
"mtd-utils" 2.1.1 was broken. Fixes it and upgrades it to latest.
The fix was to disable parallel builds. As I need this package for my use. I prefer it working serially than not working at all.

Edit: I have closed this PR because I was not using master but unstable in my git repository where I did the changes. Silly I know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115972
base-commit: 3d92c78160c997d2df32f2ada91375d8e57095a6
