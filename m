From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openrazer-daemon: Move application out of python package set
Date: Sun, 02 Oct 2022 16:12:08 +0000
Message-ID: <194095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package set is for libraries only, packages that are only applications should be moved elsewhere in the tree. The openrazer library can stay in the package set and reuse the source from the application package, if necessary.

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function.

cc @evanjs @roelvandijk @Lucus16

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194095
