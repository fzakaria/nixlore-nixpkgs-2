From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add backporting action
Date: Mon, 24 May 2021 15:57:43 +0000
Message-ID: <124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `backport <branch>` label is applied to a PR,
once the PR is merged, github-actions bot will create another PR targeting
<branch> and cherry-picking commits.

[example](https://github.com/domenkozar/nixpkgs/pull/9)

It takes a couple of minutes to fetch full history and all branches when backporting.

Once this PR is merged I'll create `backport release-21.05` label.

Where do I document this workflow for maintainers?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124273
base-commit: 17f061226736b76bcb4b807cf32f22fd61d81464
