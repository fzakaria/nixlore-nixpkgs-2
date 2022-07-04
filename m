From: "nathannaveen" <nathannaveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chore: Set permissions for GitHub actions
Date: Mon, 04 Jul 2022 01:09:52 +0000
Message-ID: <180065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180065
X-GitHub-Login: nathannaveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Restrict the GitHub token permissions only to the required ones; this way, even if the attackers will succeed in compromising your workflow, they won’t be able to do much.

- Included permissions for the action. https://github.com/ossf/scorecard/blob/main/docs/checks.md#token-permissions

https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions#permissions

https://docs.github.com/en/actions/using-jobs/assigning-permissions-to-jobs

[Keeping your GitHub Actions and workflows secure Part 1: Preventing pwn requests](https://securitylab.github.com/research/github-actions-preventing-pwn-requests/)

Signed-off-by: nathannaveen <42319948+nathannaveen@users.noreply.github.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180065
base-commit: ef3fe254f3c59455386bc92fe84164f9679b92b1
