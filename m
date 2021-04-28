From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows/editorconfig.yml: switch to pull_request_target
Date: Wed, 28 Apr 2021 00:05:23 +0000
Message-ID: <120959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120959
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (re)approvals needed for this action are somewhat inconvenient for the amount of traffic we get in this repo.

If we want to add any further actions I don't think using `pull_request_target` for all of them is a good idea with the potential issues it has but I think just for this action it's fine (and hopefully only as short term fix until we find a better solution).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120959
base-commit: 1f4dedfa64cef880c30b4818574778f167dcef00
