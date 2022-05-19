From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: backport all including v18
Date: Thu, 19 May 2022 10:18:14 +0000
Message-ID: <173602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173602
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds v18 to 21.11 but does not remove v17 so as not to break dependencies.

Done by copying the master version of the nodejs directory, so other versions get point updates too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173602
base-commit: 8b1c9b6112696e909dac325f160964a631cd54ab
