From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package auctex fails to be fetched
Date: Mon, 25 Jan 2021 17:32:16 +0000
Message-ID: <110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110796
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
At current unstable:
 - channels(root): `"nixos-21.03pre265130.f217c0ea7c1, nixpkgs-20.09pre218717.05f0934825c"`
`emacsWithPackages` fails to build auctex. The problem seems to be that it tries to fetch `https://elpa.gnu.org/packages/auctex-13.0.3.tar`, but that archive does not exist, instead for auctex the archives of all but the most up-to-date version (currently 13.0.4) are of the form `.tar.lz` (see https://elpa.gnu.org/packages/auctex.html)

**Notify maintainers**
@adisbladis I think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110796
