From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bats: 1.5.0 -> 1.6.0
Date: Fri, 25 Feb 2022 04:54:51 +0000
Message-ID: <161778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161778
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as r-ryantm PR (#161762), but fixes a Darwin test failure.

Upstream [added a test case that depends on `lsof`](https://github.com/bats-core/bats-core/pull/525/files#diff-d57b87d2c1503a4b63d2f10db15eed94ebd20e117b779abe26ccd3e38e98eee1R13) on Darwin (but uses `/proc/` on Linux).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161778
base-commit: 8725b29aa0ff69753d2daef5beb6abb454d29cfc
