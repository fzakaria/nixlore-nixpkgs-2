From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/modules: Finally remove deprecated types.optionSet
Date: Thu, 17 Mar 2022 23:42:20 +0000
Message-ID: <164651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164651
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



###### Description of changes

types.optionSet has been deprecated for almost 10 years now (0e333688cea468a28516bf6935648c03ed62a7bb)! A removal was already attempted in 2019 (https://github.com/NixOS/nixpkgs/pull/54637), but it was promptly reinstantiated since some third-party uses were discovered (https://github.com/NixOS/nixpkgs/pull/56857).

It's finally time to remove it for good :)

Ping @roberth @danbst @rycee 

###### Things done

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164651
base-commit: 056ce434a2a5eff5dceff22083cdbcb1b07e5244
