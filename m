From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Clickhouse reduce verbosity
Date: Sun, 14 Aug 2022 14:29:25 +0000
Message-ID: <186667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186667
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clickhouse default configuration has a very verbose level.
For instance, on my home server, with a small load from plausible, it generated ~1 GB of logs per day.

I don't know if introducing this kind of breaking change needs some attention or modifications in the releases notes.

Reduce verbosity level from 8 (trace) to 5 (notice).

Needs PR #186660 (first commit od this PR)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186667
base-commit: f6711af3a89fb9caf716506fbcb880d8fd1dc6c3
