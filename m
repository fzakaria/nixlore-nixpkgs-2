From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 4 to 5
Date: Mon, 10 Apr 2023 12:00:09 +0000
Message-ID: <225566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225566
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 4 to 5.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v5.0.0</h2>
<h2>Behaviour changes</h2>

- The action will no longer leave the local repository checked out on the pull request `branch`. Instead, it will leave the repository checked out on the branch or commit that it was when the action started.
- When using `add-paths`, uncommitted changes will no longer be destroyed. They will be stashed and restored at the end of the action run.

<h2>What's new</h2>

- Adds input `body-path`, the path to a file containing the pull request body.
- At the end of the action run the local repository is now checked out on the branch or commit that it was when the action started.
- Any uncommitted tracked or untracked changes are now stashed and restored at the end of the action run. Currently, this can only occur when using the `add-paths` input, which allows for changes to not be committed. Previously, any uncommitted changes would be destroyed.
- The proxy implementation has been revised but is not expected to have any change in behaviour. It continues to support the standard environment variables `http_proxy`, `https_proxy` and `no_proxy`.
- Now sets the git `safe.directory` configuration for the local repository path. The configuration is removed when the action completes. Fixes issue peter-evans/create-pull-request#1170 <https://redirect.github.com/peter-evans/create-pull-request/issues/1170>.
- Now determines the git directory path using the `git rev-parse --git-dir` command. This allows users with custom repository configurations to use the action.
- Improved handling of the `team-reviewers` input and associated errors.

<h2>News</h2>
:trophy:  create-pull-request won an award <https://twitter.com/peterevans0/status/1638463617686470657?s=20> for &quot;awesome action&quot; at the Open Source Awards at GitHub Universe. Thank you for your support and for making create-pull-request one of the top used actions. Please give it a :star:, or even buy me a coffee <https://github.com/sponsors/peter-evans>.
<h2>What's Changed</h2>

- v5 by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#1792 <https://redirect.github.com/peter-evans/create-pull-request/pull/1792>
- 15 dependency updates by `@​dependabot` <https://github.com/dependabot>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v4.2.4...v5.0.0 <https://github.com/peter-evans/create-pull-request/compare/v4.2.4...v5.0.0>
<h2>Create Pull Request v4.2.4</h2>
⚙️ Patches some recent security vulnerabilities.
<h2>What's Changed</h2>

- Update concepts-guidelines.md by `@​chrisbruford` <https://github.com/chrisbruford> in peter-evans/create-pull-request#1610 <https://redirect.github.com/peter-evans/create-pull-request/pull/1610>
- 58 dependency updates by `@​dependabot` <https://github.com/dependabot>

<h2>New Contributors</h2>

- `@​chrisbruford` <https://github.com/chrisbruford> made their first contribution in peter-evans/create-pull-request#1610 <https://redirect.github.com/peter-evans/create-pull-request/pull/1610>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v4.2.3...v4.2.4 <https://github.com/peter-evans/create-pull-request/compare/v4.2.3...v4.2.4>
<h2>Create Pull Request v4.2.3</h2>
<h2>What's Changed</h2>

- fix: add check for missing token input by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#1324 <https://redirect.github.com/peter-evans/create-pull-request/pull/1324>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v4.2.2...v4.2.3 <https://github.com/peter-evans/create-pull-request/compare/v4.2.2...v4.2.3>
<h2>Create Pull Request v4.2.2</h2>
<h2>What's Changed</h2>

- fix: support github server url for pushing to fork by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#1318 <https://redirect.github.com/peter-evans/create-pull-request/pull/1318>

</blockquote>
... (truncated)

Commits

- `5b4a9f6` <https://github.com/peter-evans/create-pull-request/commit/5b4a9f6a9e2af26e5f02351490b90d01eb8ec1e5> v5 (#1792 <https://redirect.github.com/peter-evans/create-pull-request/issues/1792>)
- `1847e5d` <https://github.com/peter-evans/create-pull-request/commit/1847e5d1d66115e99988ff4ccbe629ae5b14820b> build(deps-dev): bump eslint from 8.36.0 to 8.37.0 (#1803 <https://redirect.github.com/peter-evans/create-pull-request/issues/1803>)
- `c246f7e` <https://github.com/peter-evans/create-pull-request/commit/c246f7e9126aba0f1cc780a7133429d9771e9b66> build(deps-dev): bump `@​typescript-eslint/parser` from 5.57.0 to 5.57.1 (#1801 <https://redirect.github.com/peter-evans/create-pull-request/issues/1801>)
- `2dd2b11` <https://github.com/peter-evans/create-pull-request/commit/2dd2b11b09f0b3bf86c25cf615e4bbe624f80314> build(deps-dev): bump eslint-import-resolver-typescript (#1802 <https://redirect.github.com/peter-evans/create-pull-request/issues/1802>)
- `05d5a3c` <https://github.com/peter-evans/create-pull-request/commit/05d5a3c3f9506f8628125834beec3993d3eada67> build(deps-dev): bump `@​types/node` from 18.15.10 to 18.15.11 (#1800 <https://redirect.github.com/peter-evans/create-pull-request/issues/1800>)
- `21479f2` <https://github.com/peter-evans/create-pull-request/commit/21479f22fcc890fd56c1b5a47d47162fa907dddc> build(deps-dev): bump ts-jest from 29.0.5 to 29.1.0 (#1799 <https://redirect.github.com/peter-evans/create-pull-request/issues/1799>)
- `36a56da` <https://github.com/peter-evans/create-pull-request/commit/36a56dac0739df8d3d8ebb9e6e41026ba248ec27> build(deps-dev): bump `@​typescript-eslint/parser` from 5.56.0 to 5.57.0 (#1768 <https://redirect.github.com/peter-evans/create-pull-request/issues/1768>)
- `b7f0c97` <https://github.com/peter-evans/create-pull-request/commit/b7f0c9773b3f9bd0eb8d00cc963aceb9da2345e5> build(deps-dev): bump prettier from 2.8.6 to 2.8.7 (#1767 <https://redirect.github.com/peter-evans/create-pull-request/issues/1767>)
- `6a62596` <https://github.com/peter-evans/create-pull-request/commit/6a62596740af10ccfc9800db9f74c255f65c9055> build(deps): bump peter-evans/enable-pull-request-automerge from 2 to 3 (#1766 <https://redirect.github.com/peter-evans/create-pull-request/issues/1766>)
- `d1ed29f` <https://github.com/peter-evans/create-pull-request/commit/d1ed29fe1ea9695e51f6bdda3db7211f3294d9d5> build(deps-dev): bump `@​types/node` from 18.15.5 to 18.15.10 (#1765 <https://redirect.github.com/peter-evans/create-pull-request/issues/1765>)
- Additional commits viewable in compare view <https://github.com/peter-evans/create-pull-request/compare/v4...v5>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=4&new-version=5)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/225566
base-commit: db24d86dd8a4769c50d6b7295e81aa280cd93f35
