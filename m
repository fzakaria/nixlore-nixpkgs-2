From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_https?= =?utf-8?q?://github.com/NixO=E2=80=A6?=
Date: Mon, 19 Apr 2021 11:37:32 +0000
Message-ID: <119859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master and release branches, this action checks if the commit pushed belongs to at least one PR that has the same commit set as a merge commit.

If it doesn't, it comments on the commit about https://github.com/NixOS/nixpkgs/issues/118661

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119859
base-commit: c2900f685f6ac39bb05fd0fa60af4d369d4c6e84
