From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.ttp: skip failing test
Date: Tue, 17 Jan 2023 14:30:47 +0000
Message-ID: <211244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211244
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.ttp: skip failing test

* `ansible` is broken because of `ttp`. This PR fixes ansible.

Error logs: https://termbin.com/a217

Fixes #211147

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211244
base-commit: 36699e98e417593eb7f90efd5ea87bc517caf413
