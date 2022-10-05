From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbpf: disable auto updates for 0.8 branch
Date: Wed, 05 Oct 2022 22:17:33 +0000
Message-ID: <194658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194658
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

update bot keeps opening update to 1.0.1 PRs despite libbpf_1 being available, disable autoupdates for the old branch instead as per this comment:
https://github.com/NixOS/nixpkgs/pull/193996#issuecomment-1264508493

it might be possible to restrict the version in a pattern instead so we'd get later 0.8.x? But upstream release rate for it should be near nil, so not bothering to look.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194658
base-commit: a989aa4619162ff37bcbb8c2fb1e502658647fb2
