From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/services: invariant option docs MD conversions
Date: Wed, 27 Jul 2022 14:14:30 +0000
Message-ID: <183105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183105
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

this is much the same as #182685, only bigger. it follows the same two rules: only touch `mkOption` arguments, and don't make changes that change the manual content.

the only tests we've done on this is to build the manual before and after the changes, then diffing the results: diff was empty.

another PR that could be done with the same rules would be to add `mdDoc` to all modules that *don't* have any docbook in their option docs. that might be a good for a transition period towards using MD for everything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183105
base-commit: 0af1562d4ef67cb10b289fe7c2bd4cc6656f3e74
