From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: unlink withNuma from withEmbedded
Date: Wed, 08 Feb 2023 16:23:26 +0000
Message-ID: <215334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215334
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mariadb: unlink withNuma from withEmbedded

- Numa and Embedded is/seems unrelated.
  - https://dev.mysql.com/doc/refman/8.0/en/source-configuration-options.html#option_cmake_with_numa
- Embedded was deprecated.
  - I'm not removing it because as ajs124 said, `amarok` is still using it.

This PR targets staging because it would conflict in staging if targeted master. (Another staging PR changed same parts of file.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215334
base-commit: 555c21b15ddf3bc2b05f55cb79e6a822dace79cf
