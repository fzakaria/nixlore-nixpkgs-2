From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phantomjs: drop
Date: Sun, 20 Feb 2022 15:48:06 +0000
Message-ID: <161081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161081
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
PhantomJS 1.9.8 is affected by #90940.

###### Things done
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`: there are none
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

nixpkgs-review:
```
1 package removed:
phantomjs (†1.9.8)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161081
base-commit: d247d738b2216f4c349205ea59c1444b3126bd30
