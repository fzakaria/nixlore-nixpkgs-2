From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unvanquished: 0.53.1 -> 0.53.2
Date: Thu, 08 Sep 2022 12:56:11 +0000
Message-ID: <190328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190328
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://unvanquished.net/unvanquished-0-53-2-refinements/

Known issue: map vote can stall a server of this version. Applying a patch is tricky however, as we don't build the gamelogic in nixpkgs. If you host a server which isn't running a custom mod, and you don't need to host it on a port above 32768, you may prefer to wait until the next version before upgrading.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (no other supported platforms)
- [x] Tested basic functionality of <del>all binary files</del> graphical client only (it's a game)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/190328
base-commit: 733770ae65fbad5aac23d95b7798eb350b3890d7
