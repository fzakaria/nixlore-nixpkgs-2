From: "bronson" <bronson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Sort /etc/.clean to reduce spurious file changes
Date: Mon, 03 Oct 2022 21:18:38 +0000
Message-ID: <194291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194291
X-GitHub-Login: bronson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without sorting, the contents of `/etc/.clean` change on almost every nixos-rebuild due to Perl's nondeterministic hash key ordering.

If this patch is merged, /etc/.clean will only change when the file contents actually change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194291
base-commit: 1f4b4981ab881ca53f8f2d01c3a58f8a1313e723
