From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildenv: fix regression introduced by #134215
Date: Fri, 20 Aug 2021 12:52:10 +0000
Message-ID: <134950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134950
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @Mindavi correctly pointed out in https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-902468414, the definition of the global variable extraPrefix needs to be moved up in the file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134950
base-commit: f45fa31ab2a438ba75c3c40cf411c9c6293d1039
