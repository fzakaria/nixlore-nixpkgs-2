From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] displaylink: skip builds at hydra
Date: Thu, 01 Sep 2022 12:02:20 +0000
Message-ID: <189259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189259
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`displaylink` build fails every time because it needs to download a file manually. Skip building it.

* minor refactor/clean-up

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189259
base-commit: b24dbddb58beba7cae7ee7d7d4baeef510540ab3
