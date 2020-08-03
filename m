From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows/wait-ofborg.yml: double timeout if base branch is staging
Date: Mon, 03 Aug 2020 02:40:29 +0000
Message-ID: <94584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94584
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PRs to `staging` sometimes take a lot longer to pass eval, try to avoid a failure that may be confusing for contributors.

PRs to `staging-next`, `staging-next` -> `master`, etc will have the same problems but the people making those PRs (committers) shouldn't be overly bothered by it and can restart it themselves.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94584
base-commit: 588940d405de503d60751bfe965fe772cbb91bde
