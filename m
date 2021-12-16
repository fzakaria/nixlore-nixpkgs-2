From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.shellFor: fix value of NIX_GHC_DOCDIR
Date: Thu, 16 Dec 2021 13:27:19 +0000
Message-ID: <150968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150968
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this commit it pointed to non-existent directory, now it points to GHC
user manual. What is more important, now $NIX_GHC_DOCDIR/../.. contains
documentation with all dependenices, one subdirectory for dependency.

Closes: #150666

Ping: @sterneseemann, @maralorn

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150968
base-commit: 82ecb2df7f40b82748f0a6120549546fb2a9ad35
