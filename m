From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tbb doesn't come with cmake files
Date: Mon, 29 Jun 2020 15:50:15 +0000
Message-ID: <91773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91773
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tbb doesn't come with any information on how to link against it (neither pkgconfig files nor cmake files). The upstream project defines cmake files to make linking against it easier. Naturally third parties rely on this in their own cmake files. Not shipping them in the nix derivation introduces additional hassle to package software from said third parties.

Would it be a possibility to ship the cmake files together with tbb?

**Notify maintainers**

@thoughtpolice
@DIzFer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91773
