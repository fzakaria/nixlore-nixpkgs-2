From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.datatable: mark broken
Date: Thu, 12 May 2022 15:32:51 +0000
Message-ID: <172714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172714
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A failing dependency for e.g. `python310Packages.xgboost` so let's mark it as such
```
error: builder for '/nix/store/yazfmlnswn7k6scmwnszh3bgcyrb2b8y-python3.10-datatable-0.11.0.drv' failed with exit code 1;
       last 10 log lines:
       > | src/core/column/cast_string.cc:66:10: warning: ‘y’ may be used uninitialized [-Wmaybe-uninitialized]
       > |    66 |     *out = static_cast<V>(y);
       > |       |     ~~~~~^~~~~~~~~~~~~~~~~~~
       > | src/core/column/cast_string.cc:64:13: note: ‘y’ was declared here
       > |    64 |     int64_t y;
       > |       |             ^
       > |
       > +===============================
       > Error compiling _datatable
       >
       For full logs, run 'nix log /nix/store/yazfmlnswn7k6scmwnszh3bgcyrb2b8y-python3.10-datatable-0.11.0.drv'.
```
cc maintainer @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172714
base-commit: 44414b485d7edd6639bf90a9295acc5957a8be30
