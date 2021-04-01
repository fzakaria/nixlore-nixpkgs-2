From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fetchurl: check that `url` is a string
Date: Thu, 01 Apr 2021 20:55:10 +0000
Message-ID: <118283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118283
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we (may) get a hard to debug issue in the tarball job.

- - -
I thought I'd better give a chance to some peer review; otherwise I plan to merge in a few days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118283
base-commit: 763933b3d026b4894a84aaee88707cc4b718fc5f
