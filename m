From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [Backport release-23.05] nixos/test-driver: add `timeout` option for `wait_for_console_text`; nixos/tests/systemd-initrd-vconsole: fix test and improve reliability
Date: Thu, 15 Jun 2023 18:52:05 +0000
Message-ID: <237963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237963
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now backports #234513, #234607, and #237840. They should all be backwards compatible (though do add a new feature to the test driver) and are needed to fix the the systemd-initrd-vconsole test in Hydra for 23.05. ~ @lilyinstarlight

* [ ] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).
  * Even as a non-commiter, if you find that it does not comply, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237963
base-commit: 083cb1a04d196e35b9c8293a379266c854e284c1
