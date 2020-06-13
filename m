From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sat, 13 Jun 2020 20:40:10 +0000
Message-ID: <90257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Adding the missing `metadata` attribute (for searches, etc.)

###### Things done

Changed the `update.py` to output it, and recreated `generated.nix`.

There are no changes to the derivations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90257
base-commit: d6d07f262b171bb1e415e1a06c52288af056a98d
