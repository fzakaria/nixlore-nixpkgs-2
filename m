From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github/workflows/editorconfig.yml: remove branch restriction
Date: Tue, 04 Aug 2020 05:43:55 +0000
Message-ID: <94641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94641
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May as well remove this as it seems to be working okay and we don't want errors slipping back in via staging PRs.

I guess deleting the actions from `release-20.09` after branch off is the simplest way of limiting these to master/unstable?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94641
base-commit: 6a7f761d7329ba155e2925decbf6a255441d83ee
