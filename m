From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-23.05] ticker: 4.15.10 -> 4.15.14
Date: Tue, 13 Jun 2023 05:46:25 +0000
Message-ID: <237483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237483
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Originally proposed as part of: https://github.com/NixOS/nixpkgs/pull/236402

However backport [failed](https://github.com/NixOS/nixpkgs/pull/236402#issuecomment-1580883127) due to requiring the additional patch for the intermediate version bump [4.15.10 -> 4.15.13](https://github.com/NixOS/nixpkgs/pull/235564)

This will fix the current broken behavior for `ticker` due to API changes:https://github.com/achannarasappa/ticker/issues/247#issuecomment-1579741355

- [x] Before merging, ensure that this backport complies with the [Criteria for Backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes).

    Even as a non-commiter, if you find that it does not comply, leave a comment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237483
base-commit: c702c94e85489a9c8737588190eb46e417ea5224
