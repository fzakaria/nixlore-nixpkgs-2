From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.qtwebengine: use python3 (to fix cross)
Date: Thu, 09 Mar 2023 09:58:59 +0000
Message-ID: <220318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220318
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression in its current form attempts to invoke the python2 interpreter for the wrong (i.e. build) architecture.

Using python3 explicitly, rather than relying on aliases, fixes this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220318
base-commit: 1bf1f7a75fc139db5c500550efd51568a32cf9be
