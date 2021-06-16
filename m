From: "David Arnold" <dgx.arnold@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: nixos release notes (w/o 2105 - separate PR)
Date: Wed, 16 Jun 2021 20:23:09 +0000
Message-ID: <127134.patch.1f6969dd5e57@nixpkgs.nixlore.dev>
In-Reply-To: <127134@nixpkgs.nixlore.dev>
References: <127134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127134/commits/1f6969dd5e579a2d4ed8ffd2dc32ba184cc4eda6
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docs: nixos release notes (revise code blocks)

docs: nixos release notes (fix opt links outside of code blocks)

docs: nixos release notes (fix opt links inside of code blocks)

went fishing with:

```console
rg -A1 \
   --multiline \
   --multiline-dotall \
   '<programlisting>[^</programlisting>]+' \
| rg linkend
```

docs: nixos release notes (prettier)

docs: nixos release notes (fix zonefile codeblocks)

docs: nixos release notes (restore admonition from prettier destriction)

docs: nixos release notes (recreate xml files)

docs: nixos release notes (fix trnslation error md -> xml)

admonition with a title seem not to work

docs: nixos release notes (fix code block indentation)

docs: nixos release notes (diff after converting with https://github.com/NixOS/nixpkgs/pull/127270)

docs: nixos release notes (fix remaingin '???')

Those where not catched i a previous iteration since they didn't satisfy
the then presumed search regex `#opt-.*`

doc: nixos release notes make docbook/md conversion consistent
---
 .../from_md/release-notes/rl-1310.section.xml |    6 +
 .../from_md/release-notes/rl-1404.section.xml |  189 ++
 .../from_md/release-notes/rl-1412.section.xml |  466 ++++
 .../from_md/release-notes/rl-1509.section.xml |  776 ++++++
 .../from_md/release-notes/rl-1603.section.xml |  695 ++++++
 .../from_md/release-notes/rl-1609.section.xml |  273 ++
 .../from_md/release-notes/rl-1703.section.xml |  818 ++++++
 .../from_md/release-notes/rl-1709.section.xml |  922 +++++++
 .../from_md/release-notes/rl-1803.section.xml |  871 +++++++
 .../from_md/release-notes/rl-1809.section.xml |  941 +++++++
 .../from_md/release-notes/rl-1903.section.xml |  790 ++++++
 .../from_md/release-notes/rl-1909.section.xml | 1197 +++++++++
 .../from_md/release-notes/rl-2003.section.xml | 1497 +++++++++++
 .../from_md/release-notes/rl-2009.section.xml | 2206 +++++++++++++++++
 .../from_md/release-notes/rl-2111.section.xml |    2 +
 .../manual/release-notes/release-notes.xml    |   28 +-
 .../manual/release-notes/rl-1310.section.md   |    3 +
 nixos/doc/manual/release-notes/rl-1310.xml    |   11 -
 .../manual/release-notes/rl-1404.section.md   |   81 +
 nixos/doc/manual/release-notes/rl-1404.xml    |  179 --
 .../manual/release-notes/rl-1412.section.md   |  171 ++
 nixos/doc/manual/release-notes/rl-1412.xml    |  467 ----
 .../manual/release-notes/rl-1509.section.md   |  319 +++
 nixos/doc/manual/release-notes/rl-1509.xml    |  750 ------
 .../manual/release-notes/rl-1603.section.md   |  282 +++
 nixos/doc/manual/release-notes/rl-1603.xml    |  671 -----
 .../manual/release-notes/rl-1609.section.md   |   73 +
 nixos/doc/manual/release-notes/rl-1609.xml    |  277 ---
 .../manual/release-notes/rl-1703.section.md   |  303 +++
 nixos/doc/manual/release-notes/rl-1703.xml    |  817 ------
 .../manual/release-notes/rl-1709.section.md   |  316 +++
 nixos/doc/manual/release-notes/rl-1709.xml    |  899 -------
 .../manual/release-notes/rl-1803.section.md   |  284 +++
 nixos/doc/manual/release-notes/rl-1803.xml    |  855 -------
 .../manual/release-notes/rl-1809.section.md   |  332 +++
 nixos/doc/manual/release-notes/rl-1809.xml    |  933 -------
 .../manual/release-notes/rl-1903.section.md   |  214 ++
 nixos/doc/manual/release-notes/rl-1903.xml    |  768 ------
 .../manual/release-notes/rl-1909.section.md   |  313 +++
 nixos/doc/manual/release-notes/rl-1909.xml    |  902 -------
 .../manual/release-notes/rl-2003.section.md   |  507 ++++
 nixos/doc/manual/release-notes/rl-2003.xml    | 1252 ----------
 .../manual/release-notes/rl-2009.section.md   |  745 ++++++
 nixos/doc/manual/release-notes/rl-2009.xml    | 1838 --------------
 .../manual/release-notes/rl-2111.section.md   |   38 +-
 45 files changed, 15620 insertions(+), 10657 deletions(-)
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1310.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1404.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1412.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1509.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1603.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1609.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1703.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1709.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1803.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1809.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1903.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-1909.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
 create mode 100644 nixos/doc/manual/from_md/release-notes/rl-2009.section.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1310.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1310.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1404.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1404.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1412.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1412.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1509.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1509.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1603.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1603.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1609.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1609.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1703.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1703.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1709.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1709.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1803.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1803.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1809.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1809.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1903.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1903.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-1909.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-1909.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-2003.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-2003.xml
 create mode 100644 nixos/doc/manual/release-notes/rl-2009.section.md
 delete mode 100644 nixos/doc/manual/release-notes/rl-2009.xml

[nixlore: this patch is 1074727 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/from_md/release-notes/rl-1310.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1310.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1404.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1404.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1412.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1412.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1509.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1509.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1603.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1603.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1609.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1609.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1703.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1703.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1709.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1709.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1803.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1803.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1809.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1809.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1903.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1903.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1909.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1909.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2009.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2009.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
diff --git a/nixos/doc/manual/release-notes/release-notes.xml b/nixos/doc/manual/release-notes/release-notes.xml
diff --git a/nixos/doc/manual/release-notes/rl-1310.section.md b/nixos/doc/manual/release-notes/rl-1310.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1310.xml b/nixos/doc/manual/release-notes/rl-1310.xml
diff --git a/nixos/doc/manual/release-notes/rl-1404.section.md b/nixos/doc/manual/release-notes/rl-1404.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1404.xml b/nixos/doc/manual/release-notes/rl-1404.xml
diff --git a/nixos/doc/manual/release-notes/rl-1412.section.md b/nixos/doc/manual/release-notes/rl-1412.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1412.xml b/nixos/doc/manual/release-notes/rl-1412.xml
diff --git a/nixos/doc/manual/release-notes/rl-1509.section.md b/nixos/doc/manual/release-notes/rl-1509.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1509.xml b/nixos/doc/manual/release-notes/rl-1509.xml
diff --git a/nixos/doc/manual/release-notes/rl-1603.section.md b/nixos/doc/manual/release-notes/rl-1603.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1603.xml b/nixos/doc/manual/release-notes/rl-1603.xml
diff --git a/nixos/doc/manual/release-notes/rl-1609.section.md b/nixos/doc/manual/release-notes/rl-1609.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1609.xml b/nixos/doc/manual/release-notes/rl-1609.xml
diff --git a/nixos/doc/manual/release-notes/rl-1703.section.md b/nixos/doc/manual/release-notes/rl-1703.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
diff --git a/nixos/doc/manual/release-notes/rl-1709.section.md b/nixos/doc/manual/release-notes/rl-1709.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
diff --git a/nixos/doc/manual/release-notes/rl-1803.section.md b/nixos/doc/manual/release-notes/rl-1803.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1803.xml b/nixos/doc/manual/release-notes/rl-1803.xml
diff --git a/nixos/doc/manual/release-notes/rl-1809.section.md b/nixos/doc/manual/release-notes/rl-1809.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
diff --git a/nixos/doc/manual/release-notes/rl-1903.section.md b/nixos/doc/manual/release-notes/rl-1903.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
diff --git a/nixos/doc/manual/release-notes/rl-1909.section.md b/nixos/doc/manual/release-notes/rl-1909.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
diff --git a/nixos/doc/manual/release-notes/rl-2003.section.md b/nixos/doc/manual/release-notes/rl-2003.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
diff --git a/nixos/doc/manual/release-notes/rl-2009.section.md b/nixos/doc/manual/release-notes/rl-2009.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md

The whole patch: https://github.com/NixOS/nixpkgs/commit/1f6969dd5e579a2d4ed8ffd2dc32ba184cc4eda6.patch
