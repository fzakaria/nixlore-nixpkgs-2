From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autogen: try fixing on darwin
Date: Sun, 14 Jun 2020 07:14:07 +0000
Message-ID: <90284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90284
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and cause no rebuild elsewhere.
In commit 2988780 I forgot that patchelf makes no sense there.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90284
base-commit: 0697ad33c0bb50f010d209e13baab4e86ab52763
