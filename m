From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libsecret: fix non-deterministic fail of test-collection
Date: Thu, 09 Feb 2023 22:25:56 +0000
Message-ID: <215584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215584
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libsecret: fix non-deterministic fail of test-collection
* Problem usually happens when all CPUs are busy.

Error logs: https://gist.github.com/superherointj/08d68a9674f695e73bbabcf8c9a1e535

Upstream issue: https://gitlab.gnome.org/GNOME/libsecret/-/issues/80

Update: It is unclear if this actually solves the problem. Likely doesn't. Because at logs, timeout is 0! (Should list some timeout.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215584
base-commit: 5bc96030b03cf1199899b07a04c2076dcd1d75ff
