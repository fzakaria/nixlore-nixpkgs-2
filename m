From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: backport all including v18
Date: Thu, 19 May 2022 14:30:22 +0000
Message-ID: <173629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173629
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of all node versions currently on master, without removing v17 as to not break scripts.

I did update nodejs-latest, because it's the latest. Is that ok @jonringer or should it stay on 16 since it's a stable branch?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173629
base-commit: 4917b9fd5425980d4e72d0985bb8d7735df732d9
