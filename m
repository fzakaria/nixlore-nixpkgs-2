From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rm .github/workflows/pending-*
Date: Sun, 11 Oct 2020 19:03:17 +0000
Message-ID: <100269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100269
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These actions mess with CI status for no obvious reason. They make it
harder to tell a real eval failure from a pending build. The ofborg
builder for darwin is not working currently, so this marks many PRs
with a failed state.

cc @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100269
base-commit: 8294af02845210169290240e6fd356f6b7ea3f11
