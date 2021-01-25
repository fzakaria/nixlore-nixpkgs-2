From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nodePackages: regenerate with node2nix 1.9.0"
Date: Mon, 25 Jan 2021 10:32:38 +0000
Message-ID: <110752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#110545

@svanderburg

This breaks eval on master because zigbee2mqtt can't be currently updated. If it is updated nixpkgs-review fails with ``error: stack overflow (possible infinite recursion)`` if no ofborg eval results are available. 

~~I've reopened #110394 which does not update zigbee2mqtt which avoids this.~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110752
base-commit: ce7b327a52d1b82f82ae061754545b1c54b06c66
