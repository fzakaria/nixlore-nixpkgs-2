From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add nixpkgsUpdater, new helper for nixpkgs maintainers
Date: Tue, 28 Feb 2023 16:31:08 +0000
Message-ID: <218834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218834
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See rationale here: #217679

Example of external repository using it: https://github.com/jlesquembre/simple-flake

Only 2 fetcher are currently supported, `fetchFromGitHub` and `fetchgit`.

Probably I should add some documentation for nixpkgs, and remove the `simple-pkg` before merging, but I'd like to get some feedback first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218834
base-commit: a9bf34a2e57e94c8ef1d37eeb7000ed0f18188f5
