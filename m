From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Hydra updates
Date: Tue, 15 Feb 2022 19:53:01 +0000
Message-ID: <160202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR combines changes from #157072, #152427, and a further update to a hydra commit from last week.

TODOs:
- [x] Decide whether to keep the refactoring, or continue to provide for multiple versions of hydra. I'm leaning towards keeping the refactor in spite of the code churn it causes. The prospect of another version of hydra being reintroduced seems unlikely.
- [ ] Remove multi-versioning from the hydra NixOS tests
- [x] Potentially clean up commits (some changes, such as the maintainership changes, should probably not be rolled into the commits they currently lie in)

cc @Mindavi @dasJ who have agreed to be co-maintainers, @lovesegfault who opened the refactoring PR.

Closes #157072, closes #152427.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/160202
base-commit: 1ab1a16ba9e7d586cc493ae37761aee560bb3895
