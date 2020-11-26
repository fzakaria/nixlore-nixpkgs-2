From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab test should exercise gitaly functionality
Date: Thu, 26 Nov 2020 05:59:53 +0000
Message-ID: <104979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104979
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitaly is an essential component of GitLab which handles everything related to git repositories. The test apparently doesn't exercise it properly, leading to potential breakages, like the one we're seeing in 20.09 now, where a test of a backport did not make it clear that GitLab was essentially entirely broken by the change. See https://github.com/NixOS/nixpkgs/pull/104587#issuecomment-732287916 https://github.com/NixOS/nixpkgs/pull/104896 

Make the test properly exercise gitaly functionality (at the very least ensure that the gitaly daemon doesn't just crash)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104979
