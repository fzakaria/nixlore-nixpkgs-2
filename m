From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libdigidocpp: Fix crashes due to newer OpenSSL
Date: Fri, 03 Jun 2022 07:37:22 +0000
Message-ID: <176071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176071
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OpenSSL 1.1.1l -> 1.1.1m update introduced a regression which
libdigidocpp upstream fixed.

Pull the fix to unbreak `digidoc-tool create --file=in.txt out.asice`
as well as the graphical pendant in `qdigidoc4`.

@flokli @mmahut @sowelisuwi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176071
base-commit: 30c3cc499d4715b050de8f4a39dbf4b8edde7e5c
