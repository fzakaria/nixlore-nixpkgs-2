From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] translatelocally: init at unstable-2023-08-25
Date: Wed, 23 Aug 2023 22:01:49 +0000
Message-ID: <251051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251051
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream doesn't have proper version tags, so I'm using a commit hash
and date here. The CMake files are patched so they don't try using
the stripped .git repo data to generate a version string.

Github: closes #250867

---
GitHub: https://github.com/NixOS/nixpkgs/pull/251051
base-commit: b37283985bf2d755aeb3ddba399021f65b68758b
