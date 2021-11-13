From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oggvideotools: fix build on gcc-12
Date: Sat, 13 Nov 2021 08:39:02 +0000
Message-ID: <145724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145724
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it:

- uploaded gcc-10 fix to upstream bugtracker and pulled patch from there
- dropped explicit -O0 from CXXFLAGS to enable default optimisations

---
GitHub: https://github.com/NixOS/nixpkgs/pull/145724
base-commit: 6d3f429a203fac36639cf89d3cf85e5d74fe7d14
