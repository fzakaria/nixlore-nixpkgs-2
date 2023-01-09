From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-dotnet-module: fix mktemp
Date: Mon, 09 Jan 2023 16:33:58 +0000
Message-ID: <209899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209899
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Re-add missing `-t` arg which I erroneously removed in a98e52085584d806bd80ab203c7b75c4e361f522.

Without it, the tmpdir is created in $PWD.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209899
base-commit: 9ede79d58b475acfbcca7700fb3a9077a98700c8
