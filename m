From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cdesktopenv: fix build on upcoming binutils-2.36
Date: Sat, 20 Nov 2021 11:50:57 +0000
Message-ID: <146750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146750
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change build fails on binutils-2.36 as:

    ar clq libutil.a ...
    ar: libdeps specified more than once

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146750
base-commit: c2fc381a95252e5741246b9d51d608dc9640b41e
