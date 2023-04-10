From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-or-update-comment from 2 to 3
Date: Mon, 10 Apr 2023 12:00:15 +0000
Message-ID: <225567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225567
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-or-update-comment](https://github.com/peter-evans/create-or-update-comment) from 2 to 3.

Release notes
*Sourced from peter-evans/create-or-update-comment's releases <https://github.com/peter-evans/create-or-update-comment/releases>.*
<blockquote>
<h2>Create or Update Comment v3.0.0</h2>
<h2>What's new</h2>

- Now supports replacing reactions on a comment by setting input `reactions-edit-mode` to `replace`. The default behaviour has not changed and will `append` reactions.
- Chose how the action should append the comment body with input `append-separator`. The default behaviour is to add a `newline`. Other options are `space` and `none`.
- `body-file` is deprecated in favour of `body-path`. The behaviour is unchanged.

<h2>What's Changed</h2>

- v3 by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-or-update-comment#161 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/161>
- Update some links in the README by `@​Kurt-von-Laven` <https://github.com/Kurt-von-Laven> in peter-evans/create-or-update-comment#152 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/152>
- 9 dependency updates by `@​dependabot` <https://github.com/dependabot>

<h2>New Contributors</h2>

- `@​Kurt-von-Laven` <https://github.com/Kurt-von-Laven> made their first contribution in peter-evans/create-or-update-comment#152 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/152>

**Full Changelog**: https://github.com/peter-evans/create-or-update-comment/compare/v2.1.1...v3.0.0 <https://github.com/peter-evans/create-or-update-comment/compare/v2.1.1...v3.0.0>
<h2>Create or Update Comment v2.1.1</h2>
⚙️ Fixes the recent Json5 vulnerability.
<h2>What's Changed</h2>

- 11 dependency updates by `@​dependabot` <https://github.com/dependabot>

**Full Changelog**: https://github.com/peter-evans/create-or-update-comment/compare/v2.1.0...v2.1.1 <https://github.com/peter-evans/create-or-update-comment/compare/v2.1.0...v2.1.1>
<h2>Create or Update Comment v2.1.0</h2>
⭐ Adds input `body-file`, the path to a file containing the comment body.
<h2>What's Changed</h2>

- Replace set-output by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-or-update-comment#130 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/130>
- Bump chuhlomin/render-template from 1.5 to 1.6 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-or-update-comment#132 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/132>
- Support reading body from a file by `@​umanghome` <https://github.com/umanghome> in peter-evans/create-or-update-comment#115 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/115>
- Add input body-file by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-or-update-comment#133 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/133>

<h2>New Contributors</h2>

- `@​umanghome` <https://github.com/umanghome> made their first contribution in peter-evans/create-or-update-comment#115 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/115>

**Full Changelog**: https://github.com/peter-evans/create-or-update-comment/compare/v2.0.1...v2.1.0 <https://github.com/peter-evans/create-or-update-comment/compare/v2.0.1...v2.1.0>
<h2>Create or Update Comment v2.0.1</h2>
⚙️ Bumps `@actions/core` to transition away from deprecated runner commands <https://github.blog/changelog/2022-10-11-github-actions-deprecating-save-state-and-set-output-commands/>.
<h2>What's Changed</h2>

- Add workflow permissions by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-or-update-comment#120 <https://redirect.github.com/peter-evans/create-or-update-comment/pull/120>
- 9 dependency updates by `@​github-actions` <https://github.com/github-actions> and https://github.com/dependabot <https://github.com/dependabot>

**Full Changelog**: https://github.com/peter-evans/create-or-update-comment/compare/v2.0.0...v2.0.1 <https://github.com/peter-evans/create-or-update-comment/compare/v2.0.0...v2.0.1>
</blockquote>

Commits

- `3383acd` <https://github.com/peter-evans/create-or-update-comment/commit/3383acd359705b10cb1eeef05c0e88c056ea4666> v3 (#161 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/161>)
- `9c63576` <https://github.com/peter-evans/create-or-update-comment/commit/9c6357680f5ea232e8afaf4efc0cc92367110d78> Bump peter-evans/create-pull-request from 4 to 5 (#163 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/163>)
- `3d6c0b9` <https://github.com/peter-evans/create-or-update-comment/commit/3d6c0b9c6c6128c3f7fc6f873c0218915585ff51> ci: add missing checkout step
- `1fcda99` <https://github.com/peter-evans/create-or-update-comment/commit/1fcda994df6b557d6ae3d3afbd8b4c55bbd14f29> ci: add test v3 workflow
- `5f728c3` <https://github.com/peter-evans/create-or-update-comment/commit/5f728c3dae25f329afbe34ee4d08eef25569d79f> Bump peter-evans/enable-pull-request-automerge from 2 to 3 (#160 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/160>)
- `fd9e73c` <https://github.com/peter-evans/create-or-update-comment/commit/fd9e73cdb111244f59c4bdf94994545011a0d89c> Bump eslint from 8.36.0 to 8.37.0 (#159 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/159>)
- `384c114` <https://github.com/peter-evans/create-or-update-comment/commit/384c114887453534544cab66743e0ed42a1342a8> Bump eslint from 8.35.0 to 8.36.0 (#155 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/155>)
- `44526e3` <https://github.com/peter-evans/create-or-update-comment/commit/44526e38b60c3be1ea27a6cd6f7359f7ce3f6bc8> Bump jest from 29.4.3 to 29.5.0 (#154 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/154>)
- `b1fa5d5` <https://github.com/peter-evans/create-or-update-comment/commit/b1fa5d531f73c67e1ab3962d1c16764f188066a6> Bump eslint from 8.34.0 to 8.35.0 (#153 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/153>)
- `c5a7a98` <https://github.com/peter-evans/create-or-update-comment/commit/c5a7a9808bb4d6de79278436482399ce9a4de9d5> Merge pull request #152 <https://redirect.github.com/peter-evans/create-or-update-comment/issues/152> from Kurt-von-Laven/patch-1
- Additional commits viewable in compare view <https://github.com/peter-evans/create-or-update-comment/compare/v2...v3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-or-update-comment&package-manager=github_actions&previous-version=2&new-version=3)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225567
base-commit: db24d86dd8a4769c50d6b7295e81aa280cd93f35
