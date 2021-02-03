From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] licensor: "Fix" integration test for 2021
Date: Wed, 03 Feb 2021 17:05:52 +0000
Message-ID: <111776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111776
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `license_and_name` test depends on the year, thus failing and causing the build to fail.

###### Things done
* Use `unstable-2021-02-03` instead of `2.1.0` + patches

Use the patch from https://github.com/raftario/licensor/pull/28 that "fixes" the `license_and_name` test by bumping the year from 2020 to 2021, until the test implementation can be properly addressed

###### Security Updates
This also includes a security update from https://github.com/raftario/licensor/pull/8

Instead of adding 2 more patches (one for the test fix, one for the security update), using the latest commit from master seems to make the most sense for now

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111776
base-commit: d1f97a5eb5115289071d8449f26e7b92ce6b6709
