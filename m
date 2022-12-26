From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump zeebe-io/backport-action from 0.0.9 to 1.0.0
Date: Mon, 26 Dec 2022 11:08:00 +0000
Message-ID: <207823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207823
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [zeebe-io/backport-action](https://github.com/zeebe-io/backport-action) from 0.0.9 to 1.0.0.

Release notes
*Sourced from zeebe-io/backport-action's releases <https://github.com/zeebe-io/backport-action/releases>.*
<blockquote>
<h2>Backport-action v1.0.0</h2>
<h2>Breaking Changes</h2>

- deprecated `version` input is removed #299 <https://github-redirect.dependabot.com/zeebe-io/backport-action/issues/299>

<h2>What's Changed</h2>

- `github_token` and `github_workspace` inputs are no longer required #298 <https://github-redirect.dependabot.com/zeebe-io/backport-action/issues/298>
- git fetch performance is significantly improved #296 <https://github-redirect.dependabot.com/zeebe-io/backport-action/issues/296>
- the repo has moved to korthout/backport-action <https://github.com/korthout/backport-action> #289 <https://github-redirect.dependabot.com/zeebe-io/backport-action/issues/289>

<h2>Usage</h2>
Users are recommended to update their workflow to the new (simpler) usage <https://github.com/korthout/backport-action#usage>.
<pre lang="yaml">`- uses: actions/checkout@v3
- uses: korthout/backport-action@v1
`</pre>
<blockquote>
**Note** that `fetch-depth: 0` is no longer needed for `actions/checkout` with `korthout/backport-action@v1`
</blockquote>
<h2>Stability</h2>
From this release onwards, the action will respect SemVer <https://semver.org/>. Tags for the major releases (e.g. `v1` <https://github.com/korthout/backport-action/releases/tag/v1>) will be moved along with minor and patch releases.
This release has been battle-tested for ~1 month as `v1-rc1` <https://github.com/korthout/backport-action/releases/tag/v1-rc1>. However, if you find any bugs, please open new issues <https://github.com/korthout/backport-action/issues>, so we can fix them.
**Full Changelog**: https://github.com/zeebe-io/backport-action/compare/v0.0.9...v1.0.0 <https://github.com/zeebe-io/backport-action/compare/v0.0.9...v1.0.0>
<h2>Backport-action 1.0.0-rc1</h2>
<h2>Breaking Changes</h2>

- Remove deprecated version input by `@​korthout` <https://github.com/korthout> in zeebe-io/backport-action#299 <https://github-redirect.dependabot.com/zeebe-io/backport-action/pull/299>

<h2>What's Changed</h2>

- Optimize git fetch-depth by `@​korthout` <https://github.com/korthout> in zeebe-io/backport-action#296 <https://github-redirect.dependabot.com/zeebe-io/backport-action/pull/296>
- Default token and workspace by `@​korthout` <https://github.com/korthout> in zeebe-io/backport-action#298 <https://github-redirect.dependabot.com/zeebe-io/backport-action/pull/298>

<h2>Other</h2>

- Update dependencies to latest available

**Full Changelog**: https://github.com/zeebe-io/backport-action/compare/v0.0.9...v1-rc1 <https://github.com/zeebe-io/backport-action/compare/v0.0.9...v1-rc1>
</blockquote>

Commits

- `b42dc40` <https://github.com/korthout/backport-action/commit/b42dc402340e77bbf1b09692e3c5ef538e4f7a9c> docs: remove notice about v1 changes
- `3853723` <https://github.com/korthout/backport-action/commit/385372392d36a426e6bf8c56aef1bc63da188308> docs: update to v1
- `cc2d592` <https://github.com/korthout/backport-action/commit/cc2d5927e5c1e4c60c27b541728f1559f4d5b8da> dist: build new version
- `f09171e` <https://github.com/korthout/backport-action/commit/f09171ec5e2464bf5a42ce1dbd98083059b16c13> fix: move ownership from zeebe-io to korthout
- `d38dc00` <https://github.com/korthout/backport-action/commit/d38dc00d240855397100158bb9e43c661c56e483> dist: release v1.0.0-rc1
- `bf3a040` <https://github.com/korthout/backport-action/commit/bf3a040e351d173b6218ba3292b0a99460cda0b0> ci(backport): align with readme example
- `57dc2c5` <https://github.com/korthout/backport-action/commit/57dc2c574ef34dd82be11ba8a7fb0607e38c1c7f> docs(README): mention backport-action-test
- `5a271bc` <https://github.com/korthout/backport-action/commit/5a271bcd5b64a270412426aa4ff3fc6ac99ba4f2> docs(README): improve usage example
- `e88dda9` <https://github.com/korthout/backport-action/commit/e88dda9e7371b881be13c8d8dc4b43fb2e946812> docs(README): mention GitHub Merge Queue
- `25bf8ca` <https://github.com/korthout/backport-action/commit/25bf8ca1b5503fa39f4bc45cfadefbe4c6217c07> docs(README): improve action description
- Additional commits viewable in compare view <https://github.com/zeebe-io/backport-action/compare/v0.0.9...v1.0.0>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=zeebe-io/backport-action&package-manager=github_actions&previous-version=0.0.9&new-version=1.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/207823
base-commit: 5baf267efa245d4a4d54acd47555b3e01cf20521
