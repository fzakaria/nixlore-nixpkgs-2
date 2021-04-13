From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aliases for package sets
Date: Tue, 13 Apr 2021 05:42:46 +0000
Message-ID: <119289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119289
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

>Package sets typically do not have aliases.

said @FRidh in https://github.com/NixOS/nixpkgs/pull/116475#issuecomment-812831971

it would be good to have them, for example when a package is removed

the question is how to organize it.

it would add a huge mess to add an aliases file in addition to every package set in pkgs/top-level/

so i suggest to add a directory `aliases` in pkgs/top-level/

what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119289
